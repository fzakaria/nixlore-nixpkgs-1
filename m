From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] omnom: 0.3.0 -> 0.4.0; nixos/omnom: fix module
Date: Wed, 21 May 2025 11:55:58 +0000
Message-ID: <409314.rc2100090669@nixpkgs.nixlore.dev>
In-Reply-To: <409314.rc2099852199@nixpkgs.nixlore.dev>
References: <409314@nixpkgs.nixlore.dev> <409314.rc2099852199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409314#discussion_r2100090669
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/omnom.nix b/nixos/modules/services/misc/omnom.nix
> @@ -67,6 +67,22 @@ in
> [...]
> +                defaultText = lib.literalExpression ''
> +                  "''${config.services.omnom.dataDir}/templates"
> +                '';
> +                description = "Where templates are stored.";
> +              };
> +              static_dir = lib.mkOption {
> +                type = lib.types.path;
> +                default = "${cfg.dataDir}/static";

That's where the directory will be. We can't configure this to `"${cfg.package}/share/static"` because Omnom writes to `static/data`. Instead, we [copy this with tmpfiles](https://github.com/NixOS/nixpkgs/pull/409314/files#diff-bea2407e6c4faab93ae203e0d057587a28fcb3dd03e2f5b288b7709d7286b15aR247) to the `static_dir`, which will only be done once.
