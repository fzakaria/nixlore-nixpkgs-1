From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.{nix_2_28,nix_2_26}: switch simplified meson build
Date: Mon, 07 Apr 2025 14:55:04 +0000
Message-ID: <393509.rc2031434192@nixpkgs.nixlore.dev>
In-Reply-To: <393509.rc2031431848@nixpkgs.nixlore.dev>
References: <393509@nixpkgs.nixlore.dev> <393509.rc2031431848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393509#discussion_r2031434192
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/common-meson.nix b/pkgs/tools/package-management/nix/common-meson.nix
> @@ -0,0 +1,294 @@
> [...]
> +  dontUseCmakeConfigure = true;
> +
> +  mesonFlags =
> +    [
> +      (lib.mesonBool "bindings" false)
> +      (lib.mesonOption "perl:dbi_path" "${perlPackages.DBI}/${perl.libPrefix}")
> +      (lib.mesonOption "perl:dbd_sqlite_path" "${perlPackages.DBDSQLite}/${perl.libPrefix}")
> +      (lib.mesonEnable "perl:tests" (finalAttrs.finalPackage.doCheck && !stdenv.hostPlatform.isDarwin))

I think we want to apply this
```diff
diff --git a/meson.build b/meson.build
index 49adf9832..b66feca73 100644
--- a/meson.build
+++ b/meson.build
@@ -37,11 +37,6 @@ subproject('libexpr-c')
 subproject('libflake-c')
 subproject('libmain-c')

-# Language Bindings
-if get_option('bindings') and not meson.is_cross_build()
-  subproject('perl')
-endif
-
 # Testing
 if get_option('unit-tests')
   subproject('libutil-test-support')
```
