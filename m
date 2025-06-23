From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] gn: run hooks in build phases
Date: Mon, 23 Jun 2025 18:19:06 +0000
Message-ID: <419337.patch.d66400cd89bb@nixpkgs.nixlore.dev>
In-Reply-To: <419337@nixpkgs.nixlore.dev>
References: <419337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419337/commits/d66400cd89bbd14d7004b1c34b7efed0ea982fdc
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/gn/gn/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/gn/gn/package.nix b/pkgs/by-name/gn/gn/package.nix
index 8339722c0cbc..3f54d8a0fe8b 100644
--- a/pkgs/by-name/gn/gn/package.nix
+++ b/pkgs/by-name/gn/gn/package.nix
@@ -43,6 +43,8 @@ stdenv.mkDerivation {
   hardeningDisable = [ "format" ];
 
   configurePhase = ''
+    runHook preConfigure
+
     python build/gen.py --no-last-commit-position
     cat > out/last_commit_position.h << EOF
     #ifndef OUT_LAST_COMMIT_POSITION_H_
@@ -53,14 +55,24 @@ stdenv.mkDerivation {
 
     #endif  // OUT_LAST_COMMIT_POSITION_H_
     EOF
+
+    runHook postConfigure
   '';
 
   buildPhase = ''
+    runHook preBuild
+
     ninja -j $NIX_BUILD_CORES -C out gn
+
+    runHook postBuild
   '';
 
   installPhase = ''
+    runHook preInstall
+
     install -vD out/gn "$out/bin/gn"
+
+    runHook postInstall
   '';
 
   setupHook = ./setup-hook.sh;
