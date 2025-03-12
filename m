From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] werf: 2.24.0 -> 2.31.1
Date: Wed, 12 Mar 2025 19:10:40 +0000
Message-ID: <389319.patch.99bb6e103b0a@nixpkgs.nixlore.dev>
In-Reply-To: <389319@nixpkgs.nixlore.dev>
References: <389319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389319/commits/99bb6e103b0a068078e3a42133722c2d9887bfed
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/werf/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/we/werf/package.nix b/pkgs/by-name/we/werf/package.nix
index 4ac5ee3d7edc..31fb7254e5b9 100644
--- a/pkgs/by-name/we/werf/package.nix
+++ b/pkgs/by-name/we/werf/package.nix
@@ -1,25 +1,26 @@
 {
-  btrfs-progs,
+  lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
+  btrfs-progs,
+  writableTmpDirAsHomeHook,
   installShellFiles,
-  lib,
-  stdenv,
   versionCheckHook,
 }:
 
 buildGoModule rec {
   pname = "werf";
-  version = "2.24.0";
+  version = "2.31.1";
 
   src = fetchFromGitHub {
     owner = "werf";
     repo = "werf";
-    rev = "v${version}";
-    hash = "sha256-IU9gVEG4MsUkdX4aJYKtd11WQLODU1IYAUyiuK+la40=";
+    tag = "v${version}";
+    hash = "sha256-eEdhAY3vN6hsgggakYpGFiVjR2BBGrg1UF18gFXc8g8=";
   };
 
-  vendorHash = "sha256-1HK90RqVvpuzkhbsLh0R6/CcdO/RrXRuOr3MBN0dcLU=";
+  vendorHash = "sha256-g+QZI0mfXSIU+iBnKzMeTGuF5UB1cwOixvRhcrBGrpE=";
 
   proxyVendor = true;
 
@@ -64,6 +65,8 @@ buildGoModule rec {
       "static_build"
     ];
 
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
   preCheck =
     ''
       # Test all packages.
