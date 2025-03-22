From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gurk-rs: 0.6.2 -> 0.6.3
Date: Sat, 22 Mar 2025 03:48:36 +0000
Message-ID: <392005.patch.c7ff8cc0e122@nixpkgs.nixlore.dev>
In-Reply-To: <392005@nixpkgs.nixlore.dev>
References: <392005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392005/commits/c7ff8cc0e1224fc1175c81b2b9855eef1bbda04e
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/boxdot/gurk-rs/blob/v0.6.3/CHANGELOG.md?plain=1#L3-L25

Diff: https://github.com/boxdot/gurk-rs/compare/v0.6.2...v0.6.3

Without preparing $HOME, it makes following error

```
       > Caused by:
       >     Permission denied (os error 13)
...

       >      Summary [   0.047s] 37/56 tests run: 36 passed, 1 failed, 1 skipped
       >         FAIL [   0.027s] gurk config::tests::test_save_new_at_non_existent
```
---
 pkgs/by-name/gu/gurk-rs/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gu/gurk-rs/package.nix b/pkgs/by-name/gu/gurk-rs/package.nix
index a26e7fc32de1..2ed1f19cf064 100644
--- a/pkgs/by-name/gu/gurk-rs/package.nix
+++ b/pkgs/by-name/gu/gurk-rs/package.nix
@@ -8,6 +8,7 @@
   pkgsBuildHost,
   openssl,
   pkg-config,
+  writableTmpDirAsHomeHook,
   versionCheckHook,
   nix-update-script,
   gurk-rs,
@@ -18,13 +19,13 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "gurk-rs";
-  version = "0.6.2";
+  version = "0.6.3";
 
   src = fetchFromGitHub {
     owner = "boxdot";
     repo = "gurk-rs";
     tag = "v${version}";
-    hash = "sha256-FSnKBSRhnHwjMzC8zGU/AHBuPX44EjMLS+3wHkf6IZw=";
+    hash = "sha256-6WU5epBnCPCkEYPZvWMOGOdkw8cL+nvHKs3RnsrhJO0=";
   };
 
   postPatch = ''
@@ -33,7 +34,7 @@ rustPlatform.buildRustPackage rec {
 
   useFetchCargoVendor = true;
 
-  cargoHash = "sha256-6+AFyQjbtxKHbMhYhfu9pUoz/cWGtl5o+IA6kFO4Zjk=";
+  cargoHash = "sha256-qW+9d2Etwh9sPxgy0mZtUFtkjlFTHU5uJYTW5jLcBlo=";
 
   nativeBuildInputs = [
     protobuf
@@ -53,6 +54,8 @@ rustPlatform.buildRustPackage rec {
 
   useNextest = true;
 
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
