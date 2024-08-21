From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/varnish: change default stateDir to /run
Date: Wed, 21 Aug 2024 14:25:15 +0000
Message-ID: <336032.rc1725151544@nixpkgs.nixlore.dev>
In-Reply-To: <336032.patch.9e5316a1c58c@nixpkgs.nixlore.dev>
References: <336032@nixpkgs.nixlore.dev> <336032.patch.9e5316a1c58c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336032#discussion_r1725151544
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/varnish/default.nix b/nixos/modules/services/web-servers/varnish/default.nix
> @@ -34,8 +34,8 @@ in
> [...]
>          type = types.path;
> -        default = "/var/spool/varnish/${config.networking.hostName}";
> -        defaultText = literalExpression ''"/var/spool/varnish/''${config.networking.hostName}"'';
> +        default = "/run/varnish/${config.networking.hostName}";
> +        defaultText = literalExpression ''"/run/varnish/''${config.networking.hostName}"'';
>          description = ''
>            Directory holding all state for Varnish to run.
>          '';

I would prefer not to use `mkdir -p ` in systemd preStart/postStop, but to use `RuntimeDirectory` as in the following:

```
systemd.services.varnish = {
  preStart = lib.mkIf (cfg.stateDir != "/run/varnish/${config.networking.hostName}") ...;
  postStart = lib.mkIf (cfg.stateDir != ...) ...;
  serviceConfig.RuntimeDirectory = lib.mkIf (cfg.stateDir == ...) "varnish";
};
```
(even though there should probably be some variable for the ugly path)
