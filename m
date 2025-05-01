From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icmake: 9.03.01 -> 13.02.00
Date: Thu, 01 May 2025 18:21:26 +0000
Message-ID: <403383.patch.f516a76a0d79@nixpkgs.nixlore.dev>
In-Reply-To: <403383@nixpkgs.nixlore.dev>
References: <403383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403383/commits/f516a76a0d792aaa47afb00ce22920c5b5cb5c6f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/fbb-git/icmake/-/compare/9.03.01...13.02.00
---
 pkgs/by-name/ic/icmake/package.nix | 54 ++++++++++++++++++++----------
 1 file changed, 36 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ic/icmake/package.nix b/pkgs/by-name/ic/icmake/package.nix
index 1da38266e691..912981edc667 100644
--- a/pkgs/by-name/ic/icmake/package.nix
+++ b/pkgs/by-name/ic/icmake/package.nix
@@ -7,46 +7,64 @@
   ncurses,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "icmake";
-  version = "9.03.01";
+  version = "13.02.00";
 
   src = fetchFromGitLab {
-    sha256 = "05r0a69w0hv2qhjpb2bxd0lmp2vv5r2d4iggg6ly4miam0i318jy";
-    rev = version;
-    repo = "icmake";
     owner = "fbb-git";
+    repo = "icmake";
+    tag = finalAttrs.version;
+    hash = "sha256-bD7ykaO8ZZ1Gwpj+dpTsaJxLnf4hsJLXJK/7cCc/h6M=";
   };
 
   setSourceRoot = ''
     sourceRoot=$(echo */icmake)
   '';
 
+  postPatch = ''
+    patchShebangs .
+    substituteInPlace buildscripts/multicomp \
+      --replace-fail "/usr/bin/g++" "$CXX -std=c++23"
+    substituteInPlace INSTALL.im \
+      --replace-fail "usr/" ""
+  '';
+
   nativeBuildInputs = [ makeWrapper ];
+
   buildInputs = [ gcc ];
 
-  preConfigure = ''
-    patchShebangs ./
-    substituteInPlace INSTALL.im --replace "usr/" ""
-  '';
+  hardeningDisable = [ "fortify" ];
+
+  env.CXXFLAGS = "-std=c++23";
 
   buildPhase = ''
-    ./icm_prepare $out
-    ./icm_bootstrap x
+    runHook preBuild
+
+    ./prepare $out
+    ./buildlib x
+    ./build all
+
+    runHook postBuild
   '';
 
   installPhase = ''
-    ./icm_install all /
+    runHook preInstall
 
+    ./install all / || true
+    mkdir -p $out
+    cp -r tmp/usr/* $out
     wrapProgram $out/bin/icmbuild \
-     --prefix PATH : ${ncurses}/bin
+      --prefix PATH : ${ncurses}/bin
+
+    runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Program maintenance (make) utility using a C-like grammar";
     homepage = "https://fbb-git.gitlab.io/icmake/";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ pSub ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ pSub ];
+    platforms = lib.platforms.linux;
   };
-}
+})
