From: "igor-ramazanov" <igor-ramazanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/headplane: init module, 0.6.1
Date: Tue, 20 Jan 2026 16:50:56 +0000
Message-ID: <398667.rc2709217320@nixpkgs.nixlore.dev>
In-Reply-To: <398667.rc2566370156@nixpkgs.nixlore.dev>
References: <398667@nixpkgs.nixlore.dev> <398667.rc2566370156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398667#discussion_r2709217320
X-GitHub-Login: igor-ramazanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headplane.nix b/nixos/modules/services/networking/headplane.nix
> @@ -0,0 +1,439 @@
> [...]
> +                public_url = mkOption {
> +                  type = types.nullOr types.str;
> +                  default = null;
> +                  description = "Public URL if different. This affects certain parts of the web UI.";
> +                  example = "https://headscale.example.com";
> +                };
> +
> +                config_path = mkOption {

Done, now:
```nix
config_path = mkOption {
  type = types.nullOr types.path;
  default = config.services.headscale.configFile;
  defaultText = lib.literalExpression "config.services.headscale.configFile";
  description = ''
    Path to the Headscale configuration file.
    This is optional, but HIGHLY recommended for the best experience.
    If this is read only, Headplane will show your configuration settings
    in the Web UI, but they cannot be changed.
  '';
  example = "/etc/headscale/config.yaml";
};
```
