From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] WIP: opencode-desktop: switch to use bun.fetchDeps and bun.configHook
Date: Fri, 24 Jan 2025 04:52:24 +0000
Message-ID: <376299.patch.4029d4295563@nixpkgs.nixlore.dev>
In-Reply-To: <376299@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299/commits/4029d42955637d342f3c0e5558c9b8a83022a041
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencode-desktop/package.nix | 23 ++++++++++----------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
index 944e9d20a604..58f396264207 100644
--- a/pkgs/by-name/op/opencode-desktop/package.nix
+++ b/pkgs/by-name/op/opencode-desktop/package.nix
@@ -26,7 +26,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   inherit (opencode)
     version
     src
-    node_modules
     patches
     ;
 
@@ -58,8 +57,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     '';
 
   nativeBuildInputs = [
-    bun
-    nodejs # for patchShebangs node_modules
+    bun.configHook
     makeBinaryWrapper
     writableTmpDirAsHomeHook
   ]
@@ -84,15 +82,16 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     OPENCODE_VERSION = finalAttrs.version;
   };
 
-  configurePhase = ''
-    runHook preConfigure
-
-    cp -R "$node_modules"/. .
-    patchShebangs node_modules
-    patchShebangs packages/*/node_modules
-
-    runHook postConfigure
-  '';
+  bunWorkspaces = [ "./packages/desktop" ];
+  bunDeps = bun.fetchDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      bunWorkspaces
+      ;
+    hash = "";
+  };
 
   preBuild = lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
     # Patch electron-builder to skip code signing on macOS.
