From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] hpp-fcl: add missing dependency
Date: Mon, 26 Aug 2024 20:27:40 +0000
Message-ID: <337549.patch.ad8b4f4e4f60@nixpkgs.nixlore.dev>
In-Reply-To: <337549@nixpkgs.nixlore.dev>
References: <337549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337549/commits/ad8b4f4e4f604889cd9ba45f2d4640a7b7d3e26d
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix:
```python
>>> import hppfcl
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/dfnl1p604453r5rc29h3bnr4vjn811lj-hpp-fcl-3.0.0-pre/lib/python3.11/site-packages/hppfcl/__init__.py", line 35, in <module>
    from .hppfcl import *
ImportError: libz.so.1: cannot open shared object file: No such file or directory
```
---
 pkgs/development/libraries/hpp-fcl/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/hpp-fcl/default.nix b/pkgs/development/libraries/hpp-fcl/default.nix
index 0359abec9b08..d5e96966e4d5 100644
--- a/pkgs/development/libraries/hpp-fcl/default.nix
+++ b/pkgs/development/libraries/hpp-fcl/default.nix
@@ -10,6 +10,7 @@
 , qhull
 , pythonSupport ? false
 , python3Packages
+, zlib
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -37,6 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     assimp
     qhull
     octomap
+    zlib
   ] ++ lib.optionals (!pythonSupport) [
     boost
     eigen
