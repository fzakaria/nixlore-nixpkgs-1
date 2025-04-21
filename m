From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ecos: 2.0.7 -> 2.0.10
Date: Mon, 21 Apr 2025 22:14:30 +0000
Message-ID: <400668.patch.32002ac255ef@nixpkgs.nixlore.dev>
In-Reply-To: <400668@nixpkgs.nixlore.dev>
References: <400668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400668/commits/32002ac255eff1a5357a6914eae63122fbbde1a4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/embotech/ecos/compare/v2.0.7...v2.0.10
---
 pkgs/by-name/ec/ecos/package.nix | 31 ++++++++++++++++++++++---------
 1 file changed, 22 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ec/ecos/package.nix b/pkgs/by-name/ec/ecos/package.nix
index ed8104e73a59..736eece3f483 100644
--- a/pkgs/by-name/ec/ecos/package.nix
+++ b/pkgs/by-name/ec/ecos/package.nix
@@ -4,39 +4,52 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ecos";
-  version = "2.0.7";
+  version = "2.0.10";
 
   src = fetchFromGitHub {
     owner = "embotech";
     repo = "ecos";
-    rev = version;
-    sha256 = "1hsndim5kjvcwk5svqa4igawzahj982180xj1d7yd0dbjlgxc7w7";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WMgqDc+XAY3g2wwlefjJ0ATxR5r/jL971FZKtxsunnU=";
   };
 
   buildPhase = ''
+    runHook preBuild
+
     make all shared
+
+    runHook postBuild
   '';
 
   doCheck = true;
+
   checkPhase = ''
+    runHook preCheck
+
     make test
     ./runecos
+
+    runHook postCheck
   '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/lib
     cp lib*.a lib*.so $out/lib
     cp -r include $out/
+
+    runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Lightweight conic solver for second-order cone programming";
     homepage = "https://www.embotech.com/ECOS";
     downloadPage = "https://github.com/embotech/ecos/releases";
-    license = licenses.gpl3;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ bhipple ];
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ bhipple ];
   };
-}
+})
