From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Sun, 16 Mar 2025 20:50:43 +0000
Message-ID: <369283.rc1997705051@nixpkgs.nixlore.dev>
In-Reply-To: <369283.patch.d976d61d9ed8@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.patch.d976d61d9ed8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1997705051
X-GitHub-Login: jtojnar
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

Might be a good idea to check if it evaluates with [minimal supported Nix version](https://github.com/NixOS/nixpkgs/blob/master/lib/minver.nix). While the builtin is [supported since 2.1](https://github.com/NixOS/nix/blob/e4bda20918ad2af690c2e938211a7d362548e403/doc/manual/source/release-notes/rl-2.1.md?plain=1#L21), the parser [changed in 2.6](https://github.com/NixOS/nix/blob/e4bda20918ad2af690c2e938211a7d362548e403/doc/manual/source/release-notes/rl-2.6.md?plain=1#L6).
