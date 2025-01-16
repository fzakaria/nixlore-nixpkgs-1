From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vencloud: init at 0.0.1; nixos/vencloud: init
Date: Thu, 16 Jan 2025 11:18:46 +0000
Message-ID: <374132.rc1918278720@nixpkgs.nixlore.dev>
In-Reply-To: <374132.rc1917347340@nixpkgs.nixlore.dev>
References: <374132@nixpkgs.nixlore.dev> <374132.rc1917347340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374132#discussion_r1918278720
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/vencloud.nix b/nixos/modules/services/web-servers/vencloud.nix
> @@ -0,0 +1,100 @@
> [...]
> +          DISCORD_CLIENT_ID = mkOption {
> +            type = types.nullOr types.int;
> +            default = null;
> +            example = 321436435432;
> +            description = "The client id that should be used for discord OAuth";
> +          };
> +
> +          DISCORD_CLIENT_SECRET = mkOption {

Sure! Sorry, we should really document this pattern somewhere.
Here's an example in nixpkgs: https://github.com/NixOS/nixpkgs/blob/bb92628f7b3ffe5c3eda189046901f1a5dd661cc/nixos/modules/services/misc/cfdyndns.nix#L67

Something in this direction:
```nix
serviceConfig = {
  # ...
  LoadCredential = "discord-client-secret:${cfg.discordClientSecretFile}"
};
script = ''
  export DISCORD_CLIENT_SECRET="$(${lib.getExe' config.systemd.package "systemd-creds"} cat discord-client-secret)"
  exec ${lib.getExe cfg.package}
'';
```
