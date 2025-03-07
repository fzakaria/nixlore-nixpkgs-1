From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] netgen: hardcoding libnggui path in tcl script
Date: Fri, 07 Mar 2025 13:01:33 +0000
Message-ID: <387902.patch.a87386935316@nixpkgs.nixlore.dev>
In-Reply-To: <387902@nixpkgs.nixlore.dev>
References: <387902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387902/commits/a87386935316bc678f65aaec48c847eb4a4de3c0
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netgen/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ne/netgen/package.nix b/pkgs/by-name/ne/netgen/package.nix
index 46086c442524..d034a54c7fdb 100644
--- a/pkgs/by-name/ne/netgen/package.nix
+++ b/pkgs/by-name/ne/netgen/package.nix
@@ -78,6 +78,9 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace python/CMakeLists.txt \
       --replace-fail ''\'''${CMAKE_INSTALL_PREFIX}/''${NG_INSTALL_DIR_PYTHON}' \
                      ''\'''${CMAKE_INSTALL_PREFIX}/''${NG_INSTALL_DIR_PYTHON}:$ENV{PYTHONPATH}'
+
+    substituteInPlace ng/ng.tcl ng/onetcl.cpp \
+      --replace-fail "libnggui" "$out/lib/libnggui"
   '';
 
   nativeBuildInputs = [
@@ -121,11 +124,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "ENABLE_UNIT_TESTS" finalAttrs.finalPackage.doInstallCheck)
   ];
 
-  # Tcl script used by netgen need to be aware of environment NETGENDIR
-  postInstall = ''
-    wrapProgram "$out/bin/netgen" --set NETGENDIR "$out/bin"
-  '';
-
   # mesh generation differs on x86_64 and aarch64 platform
   # tests will fail on aarch64 platform
   doInstallCheck = stdenv.hostPlatform.isx86_64;
