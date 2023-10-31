From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwarden: 2023.4.0 -> 2023.9.3
Date: Tue, 31 Oct 2023 01:45:36 +0000
Message-ID: <264492.patch.7daca09a5e3b@nixpkgs.nixlore.dev>
In-Reply-To: <264492@nixpkgs.nixlore.dev>
References: <264492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264492/commits/7daca09a5e3b105135fdffe5f4dee015d663f202
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport from master, but backport failed because there have been a lot
of changes. This tries to be a minimal backport. Notably, trying to
backport 8aba8953dc6c4814022748eea02eece4002adcd7 caused build failures,
presumably due to some difference in buildNpmPackage.

Backport is needed to get off insecure electron_24.
---
 pkgs/tools/security/bitwarden/default.nix | 36 ++++++++---------------
 1 file changed, 12 insertions(+), 24 deletions(-)

diff --git a/pkgs/tools/security/bitwarden/default.nix b/pkgs/tools/security/bitwarden/default.nix
index 9a78b698f7af..df6b1cd9ce22 100644
--- a/pkgs/tools/security/bitwarden/default.nix
+++ b/pkgs/tools/security/bitwarden/default.nix
@@ -1,10 +1,8 @@
 { lib
-, applyPatches
 , buildNpmPackage
 , dbus
-, electron_24
+, electron_25
 , fetchFromGitHub
-, fetchpatch
 , glib
 , gnome
 , gtk3
@@ -25,31 +23,21 @@ let
   icon = "bitwarden";
 
   buildNpmPackage' = buildNpmPackage.override { nodejs = nodejs_18; };
-  electron = electron_24;
-
-  version = "2023.4.0";
-  src = applyPatches {
-    src = fetchFromGitHub {
-      owner = "bitwarden";
-      repo = "clients";
-      rev = "desktop-v${version}";
-      sha256 = "sha256-TTKDl6Py3k+fAy/kcyiMbAAKQdhVnZTyRXV8D/VpKBE=";
-    };
-
-    patches = [
-      # Bump electron to 24 and node to 18
-      (fetchpatch {
-        url = "https://github.com/bitwarden/clients/pull/5205.patch";
-        hash = "sha256-sKSrh8RHXtxGczyZScjTeiGZgTZCQ7f45ULj/j9cp6M=";
-      })
-    ];
+  electron = electron_25;
+
+  version = "2023.9.3";
+  src = fetchFromGitHub {
+    owner = "bitwarden";
+    repo = "clients";
+    rev = "desktop-v${version}";
+    sha256 = "sha256-NiMJmtCx+yD24BCyMgHLpRApNwoIJRps5qmmlVdB0G0=";
   };
 
   desktop-native = rustPlatform.buildRustPackage {
     pname = "bitwarden-desktop-native";
     inherit src version;
-    sourceRoot = "source-patched/apps/desktop/desktop_native";
-    cargoSha256 = "sha256-VW9DmSh9jvqFCZjH1SAYkydSGjXSVEbv4CmtoJBiw5Y=";
+    sourceRoot = "${src.name}/apps/desktop/desktop_native";
+    cargoSha256 = "sha256-1A5YfgiUHeyvyHEBe5MrC/MkQRZFbDkTaGKN0JY0pp4=";
 
     nativeBuildInputs = [
       pkg-config
@@ -102,7 +90,7 @@ buildNpmPackage' {
   npmBuildFlags = [
     "--workspace apps/desktop"
   ];
-  npmDepsHash = "sha256-UXDn09qyM8GwfUiWLDhhyrGFZeKtTRmQArstw+tm5iE=";
+  npmDepsHash = "sha256-HQPxmATA9bUc4NTfvYsL6fGuicU9baySCmNHahs8EF4=";
 
   ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
