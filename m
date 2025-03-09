From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vampire: 4.6.1 -> 4.9
Date: Sun, 09 Mar 2025 17:48:44 +0000
Message-ID: <388482.patch.9ee92a821d61@nixpkgs.nixlore.dev>
In-Reply-To: <388482@nixpkgs.nixlore.dev>
References: <388482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388482/commits/9ee92a821d615e6a1d4a4ce4afe306d460f7fc29
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/vampire/default.nix         | 38 ++++++++-----------
 1 file changed, 15 insertions(+), 23 deletions(-)

diff --git a/pkgs/applications/science/logic/vampire/default.nix b/pkgs/applications/science/logic/vampire/default.nix
index 407845e38d09..7e8f209702f8 100644
--- a/pkgs/applications/science/logic/vampire/default.nix
+++ b/pkgs/applications/science/logic/vampire/default.nix
@@ -2,20 +2,19 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   z3,
   zlib,
 }:
 
 stdenv.mkDerivation rec {
   pname = "vampire";
-  version = "4.6.1";
+  version = "4.9";
 
   src = fetchFromGitHub {
     owner = "vprover";
     repo = "vampire";
-    rev = "v${version}";
-    sha256 = "0z71nxjak3ibp842r8iv37w1x3cbkrmjs88lpvxqb4sgrbyk38zd";
+    tag = "v${version}casc2024";
+    hash = "sha256-NHAlPIy33u+TRmTuFoLRlPCvi3g62ilTfJ0wleboMNU=";
   };
 
   buildInputs = [
@@ -29,21 +28,6 @@ stdenv.mkDerivation rec {
     "CXX:=$(CXX)"
   ];
 
-  patches = [
-    # https://github.com/vprover/vampire/pull/54
-    (fetchpatch {
-      name = "fix-apple-cygwin-defines.patch";
-      url = "https://github.com/vprover/vampire/commit/b4bddd3bcac6a7688742da75c369b7b3213f6d1c.patch";
-      sha256 = "0i6nrc50wlg1dqxq38lkpx4rmfb3lf7s8f95l4jkvqp0nxa20cza";
-    })
-    # https://github.com/vprover/vampire/pull/55
-    (fetchpatch {
-      name = "fix-wait-any.patch";
-      url = "https://github.com/vprover/vampire/commit/6da10eabb333aec54cdf13833ea33cb851159543.patch";
-      sha256 = "1pwfpwpl23bqsgkmmvw6bnniyvp5j9v8l3z9s9pllfabnfcrcz9l";
-    })
-  ];
-
   postPatch = ''
     patch -p1 -i ${../avy/minisat-fenv.patch} -d Minisat || true
   '';
@@ -51,19 +35,27 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   fixupPhase = ''
+    runHook preFixup
+
     rm -rf z3
+
+    runHook postFixup
   '';
 
   installPhase = ''
+    runHook preInstall
+
     install -m0755 -D vampire_z3_rel* $out/bin/vampire
+
+    runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://vprover.github.io/";
     description = "Vampire Theorem Prover";
     mainProgram = "vampire";
-    platforms = platforms.unix;
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ ];
+    platforms = lib.platforms.unix;
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ ];
   };
 }
