From: "Sander" <hey@sandydoo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 77/77] haskell.compiler.ghc96{3,4}: fix builds on aarch64-linux
Date: Mon, 17 Mar 2025 14:20:09 +0000
Message-ID: <390686.patch.3822a4a4a836@nixpkgs.nixlore.dev>
In-Reply-To: <390686@nixpkgs.nixlore.dev>
References: <390686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390686/commits/3822a4a4a836a29c68436377940f05c52f02b8bc
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relax stricter pointer checks for 9.6.0 - 9.6.4.
https://gitlab.haskell.org/ghc/ghc/-/issues/24348

Fixed upstream starting with GHC 9.6.5.
---
 pkgs/development/compilers/ghc/common-hadrian.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index d9e10c96234a..b0d76fd9b3dc 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -455,6 +455,11 @@ stdenv.mkDerivation ({
     # GHC tries the host xattr /usr/bin/xattr by default which fails since it expects python to be 2.7
     export XATTR=${lib.getBin xattr}/bin/xattr
   ''
+  # Fix aarch64-linux builds of 9.6.0 - 9.6.4
+  # https://gitlab.haskell.org/ghc/ghc/-/issues/24348
+  + lib.optionalString (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64 && lib.versionAtLeast version "9.6" && lib.versionOlder version "9.6.5") ''
+    export NIX_CFLAGS_COMPILE+=" -Wno-incompatible-pointer-types"
+  ''
   # If we are not using release tarballs, some files need to be generated using
   # the boot script.
   + lib.optionalString (rev != null) ''
