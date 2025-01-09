From: "Jon Gjengset" <jon.gjengset@helsing.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cago-hakari: 0.9.33 -> 0.9.35
Date: Thu, 09 Jan 2025 08:31:04 +0000
Message-ID: <372314.patch.73e18b560696@nixpkgs.nixlore.dev>
In-Reply-To: <372314@nixpkgs.nixlore.dev>
References: <372314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372314/commits/73e18b5606967ebaa20166dc0529a2fcd8379581
X-GitHub-Login: jonhoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- <https://github.com/guppy-rs/guppy/releases/tag/cargo-hakari-0.9.34>
- <https://github.com/guppy-rs/guppy/releases/tag/cargo-hakari-0.9.35>

Also adds the `versionCheckHook` and `nix-update-script` passthru.
---
 pkgs/by-name/ca/cargo-hakari/package.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-hakari/package.nix b/pkgs/by-name/ca/cargo-hakari/package.nix
index ba5c2e999776..34a6763e2d4b 100644
--- a/pkgs/by-name/ca/cargo-hakari/package.nix
+++ b/pkgs/by-name/ca/cargo-hakari/package.nix
@@ -2,20 +2,22 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-hakari";
-  version = "0.9.33";
+  version = "0.9.35";
 
   src = fetchFromGitHub {
     owner = "guppy-rs";
     repo = "guppy";
-    rev = "cargo-hakari-${version}";
-    sha256 = "sha256-oJZiGXsOl00Bim/olYYSqt/p3j6dTw25IURcwdXYrAo=";
+    tag = "cargo-hakari-${version}";
+    hash = "sha256-+IjtK4kSm2vThgIxDsBLpoh0j9cDhhEqI6Hr2BmC7hc=";
   };
 
-  cargoHash = "sha256-V9QmaZYBXj26HJrP8gABwhhUPwBxnyLoO4O45lnPyew=";
+  cargoHash = "sha256-xMgNk82U32AtMeZJ8v2M0faHLAPkXrdIJHwOJcqE9m8=";
 
   cargoBuildFlags = [
     "-p"
@@ -26,6 +28,14 @@ rustPlatform.buildRustPackage rec {
     "cargo-hakari"
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = [ "--version" ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Manage workspace-hack packages to speed up builds in large workspaces";
     mainProgram = "cargo-hakari";
