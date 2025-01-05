From: "Manuel Bergler" <berglerma@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unbound: fix cross build
Date: Sun, 05 Jan 2025 11:24:37 +0000
Message-ID: <371101.patch.d4773d7b4a82@nixpkgs.nixlore.dev>
In-Reply-To: <371101@nixpkgs.nixlore.dev>
References: <371101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371101/commits/d4773d7b4a82db123ad5172e2a41ec217778e965
X-GitHub-Login: Corristo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this commit, trying to cross-compile `unbound` by building e.g.

  nixpkgs#legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform.unbound

via `nix build` fails with the following error message:

  line 1: yacc: command not found
---
 pkgs/by-name/un/unbound/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/unbound/package.nix b/pkgs/by-name/un/unbound/package.nix
index f91012fbe915..6c381f3eb814 100644
--- a/pkgs/by-name/un/unbound/package.nix
+++ b/pkgs/by-name/un/unbound/package.nix
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs =
     lib.optionals withMakeWrapper [ makeWrapper ]
     ++ lib.optionals withDNSTAP [ protobufc ]
-    ++ [ pkg-config flex ]
+    ++ [ pkg-config flex bison ]
     ++ lib.optionals withPythonModule [ swig ];
 
   buildInputs = [ openssl nettle expat libevent ]
