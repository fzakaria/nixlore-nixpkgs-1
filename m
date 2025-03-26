From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.{nix_2_28,nix_2_26}: switch simplified meson build
Date: Wed, 26 Mar 2025 22:24:28 +0000
Message-ID: <393509.rc2015075730@nixpkgs.nixlore.dev>
In-Reply-To: <393509.patch.abd52dd8723a@nixpkgs.nixlore.dev>
References: <393509@nixpkgs.nixlore.dev> <393509.patch.abd52dd8723a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393509#discussion_r2015075730
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/common-meson.nix b/pkgs/tools/package-management/nix/common-meson.nix
> @@ -0,0 +1,284 @@
> [...]
> +  dontUseCmakeConfigure = true;
> +
> +  mesonFlags =
> +    [
> +      (lib.mesonBool "bindings" false)
> +      (lib.mesonOption "perl:dbi_path" "${perlPackages.DBI}/${perl.libPrefix}")
> +      (lib.mesonOption "perl:dbd_sqlite_path" "${perlPackages.DBDSQLite}/${perl.libPrefix}")
> +      (lib.mesonEnable "perl:tests" (finalAttrs.doCheck && !stdenv.hostPlatform.isDarwin))

I think, because of complicated stdenv reasons, this is supposed to also use `finalPackage`. e.g. https://github.com/NixOS/nixpkgs/pull/271241#issuecomment-1834596148

```suggestion
      (lib.mesonEnable "perl:tests" (finalAttrs.finalPackage.doCheck && !stdenv.hostPlatform.isDarwin))
```
