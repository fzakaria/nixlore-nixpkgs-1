From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php81Extensions.ctype: fix build
Date: Tue, 22 Apr 2025 18:27:59 +0000
Message-ID: <400894.rc2054650986@nixpkgs.nixlore.dev>
In-Reply-To: <400894.patch.896cb724decc@nixpkgs.nixlore.dev>
References: <400894@nixpkgs.nixlore.dev> <400894.patch.896cb724decc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400894#discussion_r2054650986
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -432,10 +432,12 @@ lib.makeScope pkgs.newScope (
> [...]
> -                postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
> -                  # Broken test on aarch64-darwin
> -                  rm ext/ctype/tests/lc_ctype_inheritance.phpt
> -                '';
> +                postPatch =
> +                  lib.optionalString (stdenv.hostPlatform.isDarwin && lib.versionAtLeast php.version "8.2")
> +                    ''
> +                      # Broken test on aarch64-darwin

```suggestion
                    # Broken test on aarch64-darwin
                    ''
```
Nit: can you move the comment outside the string please?
