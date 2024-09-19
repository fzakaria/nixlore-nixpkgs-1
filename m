From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libssh: split outputs
Date: Thu, 19 Sep 2024 03:01:33 +0000
Message-ID: <342941.patch.0b3382016aed@nixpkgs.nixlore.dev>
In-Reply-To: <342941@nixpkgs.nixlore.dev>
References: <342941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342941/commits/0b3382016aede0ef95359478eb11b5c8d85423b7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libssh/default.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/libssh/default.nix b/pkgs/development/libraries/libssh/default.nix
index be94c99aa389..ad6a4322bc1a 100644
--- a/pkgs/development/libraries/libssh/default.nix
+++ b/pkgs/development/libraries/libssh/default.nix
@@ -22,11 +22,7 @@ stdenv.mkDerivation rec {
     hash = "sha256-FLfcxy6R4IFRxYuYGntXCrJmP2MOfSg3ZF1anGEsG3k=";
   };
 
-  # Do not split 'dev' output until lib/cmake/libssh/libssh-config.cmake
-  # is fixed to point INTERFACE_INCLUDE_DIRECTORIES to .dev output.
-  # Otherwise it breaks `plasma5Packages.kio-extras`:
-  #   https://hydra.nixos.org/build/221540008/nixlog/3/tail
-  #outputs = [ "out" "dev" ];
+  outputs = [ "out" "dev" ];
 
   postPatch = ''
     # Fix headers to use libsodium instead of NaCl
@@ -37,13 +33,15 @@ stdenv.mkDerivation rec {
   # included in `buildInputs` such as libX11.
   cmakeFlags = [ "-DWITH_EXAMPLES=OFF" ];
 
-  # single output, otherwise cmake and .pc files point to the wrong directory
-  # outputs = [ "out" "dev" ];
-
   buildInputs = [ zlib openssl libsodium ];
 
   nativeBuildInputs = [ cmake pkg-config ];
 
+  postFixup = ''
+    substituteInPlace $dev/lib/cmake/libssh/libssh-config.cmake \
+      --replace-fail "set(_IMPORT_PREFIX \"$out\")" "set(_IMPORT_PREFIX \"$dev\")"
+  '';
+
   passthru.tests = {
     inherit ffmpeg sshping wireshark;
   };
