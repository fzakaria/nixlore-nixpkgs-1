From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] gmp: Fix build with gcc-15
Date: Sun, 29 Jun 2025 20:58:16 +0000
Message-ID: <421115.patch.88686e2fe3a9@nixpkgs.nixlore.dev>
In-Reply-To: <421115@nixpkgs.nixlore.dev>
References: <421115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421115/commits/88686e2fe3a9657520a7bed0e0eb53e736345485
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gmp/6.x.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/gmp/6.x.nix b/pkgs/development/libraries/gmp/6.x.nix
index 2e3fdc532059..25e0a324ec12 100644
--- a/pkgs/development/libraries/gmp/6.x.nix
+++ b/pkgs/development/libraries/gmp/6.x.nix
@@ -48,6 +48,12 @@ let
     configureFlags =
       [
         "--with-pic"
+        # gcc-15 have c23 standard by default, where "void foo()" now means "void foo(void)".
+        #
+        # The "configure" script relies on c17 and below semantics for "long long
+        # reliability test 1" (defined in aclocal.m4)
+        "CFLAGS=-std=c99"
+
         (lib.enableFeature cxx "cxx")
         # Build a "fat binary", with routines for several sub-architectures
         # (x86), except on Solaris where some tests crash with "Memory fault".
