From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/55] libsemanage: remove 'with lib;'
Date: Tue, 13 Aug 2024 20:27:08 +0000
Message-ID: <334470.patch.d8b1932c8242@nixpkgs.nixlore.dev>
In-Reply-To: <334470@nixpkgs.nixlore.dev>
References: <334470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334470/commits/d8b1932c82423e76c8d198cb7656e4cb2d15b219
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/libsemanage/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/libsemanage/default.nix b/pkgs/os-specific/linux/libsemanage/default.nix
index 966ac7c945b0..1c1d66432db4 100644
--- a/pkgs/os-specific/linux/libsemanage/default.nix
+++ b/pkgs/os-specific/linux/libsemanage/default.nix
@@ -2,8 +2,6 @@
 , enablePython ? true, swig ? null, python ? null
 }:
 
-with lib;
-
 stdenv.mkDerivation rec {
   pname = "libsemanage";
   version = "3.7";
@@ -14,13 +12,13 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-4WbK4ppBfasAjbnKCHQCPzU6MBewdpOgNu2XSH7aNbE=";
    };
 
-  outputs = [ "out" "dev" "man" ] ++ optional enablePython "py";
+  outputs = [ "out" "dev" "man" ] ++ lib.optional enablePython "py";
 
   strictDeps = true;
 
-  nativeBuildInputs = [ bison flex pkg-config ] ++ optional enablePython swig;
+  nativeBuildInputs = [ bison flex pkg-config ] ++ lib.optional enablePython swig;
   buildInputs = [ libsepol libselinux bzip2 audit ]
-    ++ optional enablePython python;
+    ++ lib.optional enablePython python;
 
   makeFlags = [
     "PREFIX=$(out)"
@@ -43,7 +41,7 @@ stdenv.mkDerivation rec {
   # cc1: all warnings being treated as errors
   env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error=clobbered" ];
 
-  installTargets = [ "install" ] ++ optionals enablePython [ "install-pywrap" ];
+  installTargets = [ "install" ] ++ lib.optionals enablePython [ "install-pywrap" ];
 
   enableParallelBuilding = true;
 
