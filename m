From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: introduce plugin infrastructure
Date: Thu, 07 May 2026 13:00:18 +0000
Message-ID: <424464.rc3201585990@nixpkgs.nixlore.dev>
In-Reply-To: <424464.patch.0541efdcf6cd@nixpkgs.nixlore.dev>
References: <424464@nixpkgs.nixlore.dev> <424464.patch.0541efdcf6cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424464#discussion_r3201585990
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
> @@ -51,6 +87,21 @@ in
> [...]
> +              Enabled = mkOption {
> +                default = (builtins.length cfg.plugins) != 0;
> +                defaultText = literalExpression "builtins.length \"\${config.services.navidrome.plugins != 0}\"";
> +                description = "Enable plugins in navidrome (auto-enable if plugins array has plugins)";
> +              };
> +              Folder = mkOption {
> +                default = "${cfg.finalPackage}/share/plugins";
> +                description = "The folder containing navidrome plugins.";

```suggestion
                description = ''
                	The directory containing navidrome plugins.
                	
                	This directory is automatically created from plugins defined in {option}`services.navidrome.plugins`.
                '';
```
