From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clash-rs: 0.7.7 -> 0.8.0
Date: Sat, 14 Jun 2025 13:03:13 +0000
Message-ID: <416685.patch.2b28f8e9daf2@nixpkgs.nixlore.dev>
In-Reply-To: <416685@nixpkgs.nixlore.dev>
References: <416685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416685/commits/2b28f8e9daf2262721a406bfe90f274d07cea557
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clash-rs/package.nix          | 20 ++++++++++++-------
 .../cl/clash-rs/unbounded-shifts.patch        | 13 ------------
 2 files changed, 13 insertions(+), 20 deletions(-)
 delete mode 100644 pkgs/by-name/cl/clash-rs/unbounded-shifts.patch

diff --git a/pkgs/by-name/cl/clash-rs/package.nix b/pkgs/by-name/cl/clash-rs/package.nix
index b0dc46f1cc28..a6dd435d9706 100644
--- a/pkgs/by-name/cl/clash-rs/package.nix
+++ b/pkgs/by-name/cl/clash-rs/package.nix
@@ -4,24 +4,21 @@
   rustPlatform,
   protobuf,
   versionCheckHook,
+  nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "clash-rs";
-  version = "0.7.7";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "Watfaq";
     repo = "clash-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-x89sFBQ6bAIHvaRTCxqKKgFKo7PpquVze0R6VicwrJw=";
+    hash = "sha256-bwRq+I4GstvPayhOuC91gFnNShgUvO3qFLpXCcERkeQ=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-jfc0Rmt9eEN3ds5Rakj+IcJcUa28CbhiSu4AfqHurf0=";
-
-  patches = [
-    ./unbounded-shifts.patch
-  ];
+  cargoHash = "sha256-ka5DEE6kXhsEMWevVpcBjHsuyTrut7olhGCanL49dYg=";
 
   nativeInstallCheckInputs = [
     protobuf
@@ -49,6 +46,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doInstallCheck = true;
   versionCheckProgramArg = "--version";
 
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "^v(\\d+\\.\\d+\\.\\d+)$"
+      ];
+    };
+  };
+
   meta = {
     description = "Custom protocol, rule based network proxy software";
     homepage = "https://github.com/Watfaq/clash-rs";
diff --git a/pkgs/by-name/cl/clash-rs/unbounded-shifts.patch b/pkgs/by-name/cl/clash-rs/unbounded-shifts.patch
deleted file mode 100644
index ab6c43b7a264..000000000000
--- a/pkgs/by-name/cl/clash-rs/unbounded-shifts.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/clash_lib/src/lib.rs b/clash_lib/src/lib.rs
-index 6ada034..420e465 100644
---- a/clash_lib/src/lib.rs
-+++ b/clash_lib/src/lib.rs
-@@ -2,7 +2,7 @@
- #![feature(ip)]
- #![feature(sync_unsafe_cell)]
- #![feature(let_chains)]
--#![cfg_attr(not(version("1.86.0")), feature(unbounded_shifts))]
-+#![feature(unbounded_shifts)]
- 
- #[macro_use]
- extern crate anyhow;
