From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cpython: Use config.allowUnreproducibleOptimizations
Date: Fri, 26 Jul 2024 10:07:07 +0000
Message-ID: <330136.patch.5bc0901a6eba@nixpkgs.nixlore.dev>
In-Reply-To: <330136@nixpkgs.nixlore.dev>
References: <330136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330136/commits/5bc0901a6eba853aeccf732f0fc18efc85fb3329
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/cpython/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 5a1172786147..127caa9851dd 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -1,4 +1,5 @@
-{ lib
+{ config
+, lib
 , stdenv
 , fetchurl
 , fetchpatch
@@ -64,7 +65,7 @@
 
 # pgo (not reproducible) + -fno-semantic-interposition
 # https://docs.python.org/3/using/configure.html#cmdoption-enable-optimizations
-, enableOptimizations ? false
+, enableOptimizations ? config.allowUnreproducibleOptimizations
 
 # improves performance, but remains reproducible
 , enableNoSemanticInterposition ? true
