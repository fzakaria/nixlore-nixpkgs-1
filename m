From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Tue, 18 Mar 2025 12:24:14 +0000
Message-ID: <369283.rc2000931409@nixpkgs.nixlore.dev>
In-Reply-To: <369283.rc1997705051@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.rc1997705051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r2000931409
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typst/typst-packages.nix b/pkgs/by-name/ty/typst/typst-packages.nix
> @@ -0,0 +1,39 @@
> [...]
> +          meta = {
> +            inherit (packageSpec) description;
> +            maintainers = with lib.maintainers; [ cherrypiejam ];
> +            license = lib.map (lib.flip lib.getAttr lib.licensesSpdx) packageSpec.license;
> +          } // (if packageSpec ? "homepage" then { inherit (packageSpec) homepage; } else { });
> +        }
> +      ) { }
> +    ) (lib.importTOML ./typst-packages-from-universe.toml)

I'll do that, as I authored the [last PR to fix Nix 2.3 eval](https://github.com/NixOS/nixpkgs/pull/390740). It does in fact eval.
