From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwarden-desktop: further simplify checkPhase
Date: Fri, 18 Oct 2024 15:18:10 +0000
Message-ID: <349554.patch.e89fc9caf5e7@nixpkgs.nixlore.dev>
In-Reply-To: <349554@nixpkgs.nixlore.dev>
References: <349554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349554/commits/e89fc9caf5e7acd48e1a4663a7860a4ebc2e30c7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitwarden-desktop/package.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
index bd023bcb76c8..ce31c0fdd96c 100644
--- a/pkgs/by-name/bi/bitwarden-desktop/package.nix
+++ b/pkgs/by-name/bi/bitwarden-desktop/package.nix
@@ -127,7 +127,7 @@ in buildNpmPackage rec {
   postBuild = ''
     pushd apps/desktop
 
-    # desktop_native/index.js loads a file of that name regarldess of the libc being used
+    # desktop_native/index.js loads a file of that name regardless of the libc being used
     mv desktop_native/napi/desktop_napi.* desktop_native/napi/desktop_napi.linux-${bitwardenDesktopNativeArch}-musl.node
 
     npm exec electron-builder -- \
@@ -148,17 +148,14 @@ in buildNpmPackage rec {
     "--skip=password::password::tests::test"
   ];
 
-  checkPhase = ''
-    runHook preCheck
-
-    (
-      cd ${cargoRoot}
-      HOME=$(mktemp -d)
-      cargoCheckType=release
-      cargoCheckHook
-    )
+  preCheck = ''
+    pushd ${cargoRoot}
+    cargoCheckType=release
+    HOME=$(mktemp -d)
+  '';
 
-    runHook postCheck
+  postCheck = ''
+    popd
   '';
 
   installPhase = ''
