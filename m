From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] signal-desktop-source: build sticker-creator
Date: Tue, 01 Apr 2025 17:44:53 +0000
Message-ID: <395239.patch.e15273d77939@nixpkgs.nixlore.dev>
In-Reply-To: <395239@nixpkgs.nixlore.dev>
References: <395239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395239/commits/e15273d77939cd79462bd7a33183cdb09eac972a
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../si/signal-desktop-source/package.nix      | 38 +++++++++++++++++--
 1 file changed, 34 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/si/signal-desktop-source/package.nix b/pkgs/by-name/si/signal-desktop-source/package.nix
index 8df7a2ca3b28..e50e896c7aca 100644
--- a/pkgs/by-name/si/signal-desktop-source/package.nix
+++ b/pkgs/by-name/si/signal-desktop-source/package.nix
@@ -74,18 +74,47 @@ let
     '';
   });
 
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "signal-desktop-source";
   version = "7.48.0";
 
   src = fetchFromGitHub {
     owner = "signalapp";
     repo = "Signal-Desktop";
-    tag = "v${finalAttrs.version}";
+    tag = "v${version}";
     hash = "sha256-/jtuGsBOFsSgJZNpRilWZ0daI0iYVziZBaF/vLvQ7NU=";
   };
 
+  stickerCreator = stdenv.mkDerivation (finalAttrs: {
+    pname = "signal-desktop-sticker-creator";
+    inherit version;
+    src = src + "/sticker-creator";
+
+    pnpmDeps = pnpm.fetchDeps {
+      inherit (finalAttrs) pname src version;
+      hash = "sha256-TuPyRVNFIlR0A4YHMpQsQ6m+lm2fsp79FzQ1P5qqjIc=";
+    };
+
+    nativeBuildInputs = [
+      nodejs
+      (pnpm.override { inherit nodejs; }).configHook
+    ];
+
+    buildPhase = ''
+      runHook preBuild
+      pnpm run build
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      cp -r dist $out
+      runHook postInstall
+    '';
+  });
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "signal-desktop-source";
+  inherit src version;
+
   nativeBuildInputs = [
     nodejs
     (pnpm.override { inherit nodejs; }).configHook
@@ -136,6 +165,7 @@ stdenv.mkDerivation (finalAttrs: {
     export npm_config_nodedir=${electron-headers}
     cp -r ${electron.dist} electron-dist
     chmod -R u+w electron-dist
+    cp -r ${stickerCreator} sticker-creator/dist
 
     pnpm run generate
     pnpm exec electron-builder \
