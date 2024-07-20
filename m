From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cffi: disable tests on FreeBSD
Date: Sat, 20 Jul 2024 23:50:32 +0000
Message-ID: <328776.patch.c60070110e1a@nixpkgs.nixlore.dev>
In-Reply-To: <328776@nixpkgs.nixlore.dev>
References: <328776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328776/commits/c60070110e1ae87df1ea4ca9f381e5846d50726f
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test suite cannot work on FreeBSD under nix. It only works on linux
because of hardcoded exceptions in the library loading logic which are
not present for FreeBSD, requiring it to fall back to /sbin/ldconfig
(does not work obviously).
---
 pkgs/development/python-modules/cffi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cffi/default.nix b/pkgs/development/python-modules/cffi/default.nix
index 83c955b3c1c0..c0463855348e 100644
--- a/pkgs/development/python-modules/cffi/default.nix
+++ b/pkgs/development/python-modules/cffi/default.nix
@@ -84,7 +84,7 @@ else
     # The tests use -Werror but with python3.6 clang detects some unreachable code.
     env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-unused-command-line-argument -Wno-unreachable-code -Wno-c++11-narrowing";
 
-    doCheck = !stdenv.hostPlatform.isMusl;
+    doCheck = !stdenv.hostPlatform.isMusl && !stdenv.hostPlatform.isFreeBSD;
 
     nativeCheckInputs = [ pytestCheckHook ];
 
