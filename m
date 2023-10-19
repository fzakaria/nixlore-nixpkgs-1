From: "Hraban Luyat" <hraban@0brg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] sbcl: disable floating point tests
Date: Thu, 19 Oct 2023 16:03:45 +0000
Message-ID: <262107.patch.65e653154631@nixpkgs.nixlore.dev>
In-Reply-To: <262107@nixpkgs.nixlore.dev>
References: <262107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262107/commits/65e6531546311119ceda42a10848b43990f9f39b
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/sbcl/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
index 7ef7cd3201b1..62cb4ebbd587 100644
--- a/pkgs/development/compilers/sbcl/default.nix
+++ b/pkgs/development/compilers/sbcl/default.nix
@@ -106,6 +106,10 @@ stdenv.mkDerivation (self: rec {
     "aarch64-linux"
   ]) ''
     rm -f tests/foreign-stack-alignment.impure.lisp
+    # Floating point tests are fragile
+    # https://sourceforge.net/p/sbcl/mailman/message/58728554/
+    rm -f tests/compiler.pure.lisp \
+          tests/float.pure.lisp
   '') + (if purgeNixReferences
     then
       # This is the default location to look for the core; by default in $out/lib/sbcl
