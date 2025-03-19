From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Wed, 19 Mar 2025 18:24:44 +0000
Message-ID: <369283.rc2003991400@nixpkgs.nixlore.dev>
In-Reply-To: <369283.patch.d976d61d9ed8@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.patch.d976d61d9ed8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r2003991400
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typst/typst-packages.nix b/pkgs/by-name/ty/typst/typst-packages.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +              meta = {
> +                inherit (packageSpec) description;
> +                maintainers = with lib.maintainers; [ cherrypiejam ];
> +                license = lib.map (lib.flip lib.getAttr lib.licensesSpdx) packageSpec.license;
> +              } // (if packageSpec ? "homepage" then { inherit (packageSpec) homepage; } else { });
> +            })
> +          ) { };

The following suggestion should make the `<pkg>.typstDeps` attributes change when `typstPackags` get extended.
```suggestion
          ) { typstPackages = final; };
```
