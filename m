From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dart.printing: refactor
Date: Sat, 08 Mar 2025 10:46:16 +0000
Message-ID: <388172.patch.3661ec5d9af6@nixpkgs.nixlore.dev>
In-Reply-To: <388172@nixpkgs.nixlore.dev>
References: <388172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388172/commits/3661ec5d9af61f98ccfeec4f2784d94fa5a60aa2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package-source-builders/printing/default.nix    | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/dart/package-source-builders/printing/default.nix b/pkgs/development/compilers/dart/package-source-builders/printing/default.nix
index 45f64c73016c..b850cf009621 100644
--- a/pkgs/development/compilers/dart/package-source-builders/printing/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/printing/default.nix
@@ -11,17 +11,26 @@ stdenv.mkDerivation rec {
   inherit version src;
   inherit (src) passthru;
 
+  prePatch = ''
+    if [ -d printing ]; then pushd printing; fi
+  '';
+
   patches = [
     (replaceVars ./printing.patch {
       inherit pdfium-binaries;
     })
   ];
 
+  postPatch = ''
+    popd || true
+  '';
+
+  dontBuild = true;
+
   installPhase = ''
     runHook preInstall
 
-    mkdir $out
-    cp -a ./* $out/
+    cp -r . $out
 
     runHook postInstall
   '';
