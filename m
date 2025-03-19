From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Wed, 19 Mar 2025 00:14:56 +0000
Message-ID: <369283.rc2002186654@nixpkgs.nixlore.dev>
In-Reply-To: <369283.patch.d976d61d9ed8@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.patch.d976d61d9ed8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r2002186654
X-GitHub-Login: ShamrockLee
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

```suggestion
      ) { typstPackages = final; }
      ) versionSet
      // {
        ${name} = final.${"${name}_${
          lib.replaceStrings [ "." "_" ] (lib.last (lib.attrNames versionSet))
        }";
      };
    ) (lib.importTOML ./typst-packages-from-universe.toml)
```
