From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Wed, 14 May 2025 20:24:10 +0000
Message-ID: <406825.rc2089685770@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2087553126@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2087553126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2089685770
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/default.nix b/ci/eval/default.nix
> @@ -36,26 +36,48 @@ let
> [...]
>  
>    attrpathsSuperset =
> +    {
> +      # Evaluates attrpaths from all supported systems, then takes the unique union of the
> +      # results. This isn't the default because it doesn't match Hydra's behavior, but this
> +      # can be useful for testing sets whose existence is gated on some platform. For
> +      # example, strict mode would have caught https://github.com/NixOS/nixpkgs/pull/406303.
> +      evalSystems ? [ "x86_64-linux" ],

First one is in the above outdated diff: https://github.com/NixOS/nixpkgs/pull/406303. (The attrpath in question only existed when evaling on Darwin, so Hydra never caught it.)

Second, this isn't really a breakage, but a good idea of how this can cause issues:
```diff
--- result/release-checks-eval/outpaths.json    1969-12-31 19:00:01.000000000 -0500
+++ result/hydra-emulation-eval/outpaths.json    1969-12-31 19:00:01.000000000 -0500
@@ -16507,9 +16507,6 @@
   "elf-header-real.aarch64-darwin": {
     "out": "/nix/store/yy930m0s4zizybbw1q4jqhsd3ajrcc73-elf-header-2.40"
   },
-  "elf-header.aarch64-darwin": {
-    "out": "/nix/store/yy930m0s4zizybbw1q4jqhsd3ajrcc73-elf-header-2.40"
-  },
   "elf-info.aarch64-darwin": {
     "out": "/nix/store/sc8gph0b1x7yjq5vfd3cszhysg3cvqma-elf-info-0.3.0"
   },
@@ -60053,12 +60050,6 @@
   "libinstpatch.aarch64-darwin": {
     "out": "/nix/store/dxv9p299b6v5vsl2k56l0fz2m9zqf26y-libinstpatch-1.1.6"
   },
-  "libintl.aarch64-darwin": {
-    "doc": "/nix/store/bimazwwhk14v3ckdngcsg7wippgniz6v-gettext-0.22.5-doc",
-    "info": "/nix/store/h1wk3blp70f03kmd1vx247ng2f1ngkll-gettext-0.22.5-info",
-    "man": "/nix/store/h0y6w68qd5ma7310afcmi9cdchx04v9f-gettext-0.22.5-man",
-    "out": "/nix/store/f5787h407j2jajnc64jq6zv0jrn3qz5j-gettext-0.22.5"
-  },
   "libiodbc.aarch64-darwin": {
     "out": "/nix/store/whbjvnmvsz2i9wzx6gql9db4g0qma656-libiodbc-3.52.16"
   },
@@ -194681,9 +194672,6 @@
   "tests.pkg-config.defaultPkgConfigPackages.gnome-keyring-1.aarch64-darwin": {
     "out": "/nix/store/0m19wz0862ydvm4x0aid880zhdf65ci4-check-pkg-config-libgnome-keyring"
   },
-  "tests.pkg-config.defaultPkgConfigPackages.hidapi.aarch64-darwin": {
-    "out": "/nix/store/0q8cgg2qpm57660yrqk196x5i67lwx8j-check-pkg-config-hidapi"
-  },
   "tests.pkg-config.defaultPkgConfigPackages.icu-i18n.aarch64-darwin": {
     "out": "/nix/store/va0vymwzp20936n1n6x6c5wwlv9j37pa-check-pkg-config-icu4c"
   },
```

This is the result of the full coverage eval for `aarch64-darwin`. Notice how some attrs just don't exist when Hydra evals it?
