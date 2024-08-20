From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic.python312: fix build
Date: Tue, 20 Aug 2024 04:21:50 +0000
Message-ID: <335986.patch.f4917d289376@nixpkgs.nixlore.dev>
In-Reply-To: <335986@nixpkgs.nixlore.dev>
References: <335986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335986/commits/f4917d2893765f95e8e0e14656bb907a93b5db0a
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/cpython/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index dd569db15358..828f729a735a 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -455,6 +455,10 @@ in with passthru; stdenv.mkDerivation (finalAttrs: {
     "ac_cv_func_lchmod=no"
   ] ++ optionals static [
     "LDFLAGS=-static"
+    "MODULE_BUILDTYPE=static"
+  ] ++ optionals (stdenv.hostPlatform.isStatic && stdenv.hostPlatform.isMusl) [
+    # dlopen is a no-op in static musl builds, and since we build everything without -fPIC it's better not to pretend.
+    "ac_cv_func_dlopen=no"
   ];
 
   preConfigure = ''
