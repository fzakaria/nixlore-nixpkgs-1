From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.blink-cmp: add updateScript
Date: Tue, 03 Dec 2024 10:01:19 +0000
Message-ID: <358078.rc1867411596@nixpkgs.nixlore.dev>
In-Reply-To: <358078.rc1867277837@nixpkgs.nixlore.dev>
References: <358078@nixpkgs.nixlore.dev> <358078.rc1867277837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358078#discussion_r1867411596
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/blink-cmp/default.nix b/pkgs/applications/editors/vim/plugins/blink-cmp/default.nix
> @@ -32,6 +35,16 @@ vimUtils.buildVimPlugin {
>      mkdir -p target/release
>      ln -s ${blink-fuzzy-lib}/lib/libblink_cmp_fuzzy.${libExt} target/release/libblink_cmp_fuzzy.${libExt}
>    '';
> +
> +  passthru = {
> +    updateScript = nix-update-script {
> +      attrPath = "vimPlugins.blink-cmp.blink-fuzzy-lib";
> +    };

I'm using `nix-update` from the latest nixpkgs and it's updating `cargoHash` without specifying the `attrPath`:
```console
nix run github:NixOS/nixpkgs#nix-update vimPlugins.blink-cmp.blink-fuzzy-lib
```
Git diff without attr path
```diff
---
 pkgs/applications/editors/vim/plugins/blink-cmp/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/blink-cmp/default.nix b/pkgs/applications/editors/vim/plugins/blink-cmp/default.nix
index b4a3f3cf1125..60a8ee55ca57 100644
--- a/pkgs/applications/editors/vim/plugins/blink-cmp/default.nix
+++ b/pkgs/applications/editors/vim/plugins/blink-cmp/default.nix
@@ -7,12 +7,12 @@
   nix-update-script,
 }:
 let
-  version = "0.6.2";
+  version = "0.7.1";
   src = fetchFromGitHub {
     owner = "Saghen";
     repo = "blink.cmp";
     rev = "refs/tags/v${version}";
-    hash = "sha256-uAIO8Q9jQvZ36Ngz9dURH7Jo7+WX/swauhj3ltIkZ5c=";
+    hash = "sha256-IHl+XIldo2kculpbiOuLIJ6RJbFODiRlQU4x8hvE7pI=";
   };
   libExt = if stdenv.hostPlatform.isDarwin then "dylib" else "so";
   blink-fuzzy-lib = rustPlatform.buildRustPackage {
@@ -20,7 +20,7 @@ let
     pname = "blink-fuzzy-lib";
 
     useFetchCargoVendor = true;
-    cargoHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+    cargoHash = "sha256-XXI2jEoD6XbFNk3O8B6+aLzl1ZcJq1VinQXb+AOw8Rw=";
 
     env = {
       # TODO: remove this if plugin stops using nightly rust
-- 
```
