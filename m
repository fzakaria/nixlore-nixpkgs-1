From: "Guillermo Rodriguez" <guillermo@telos.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add enableDebug argument on cpython default
Date: Thu, 22 May 2025 22:57:44 +0000
Message-ID: <409943.patch.72ae042dc67e@nixpkgs.nixlore.dev>
In-Reply-To: <409943@nixpkgs.nixlore.dev>
References: <409943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409943/commits/72ae042dc67e1cae0ff0f430818563a154d0e811
X-GitHub-Login: guilledk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/cpython/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index ba93166c2b66..9a0a18488aa7 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -71,6 +71,7 @@
   enableFramework ? false,
   noldconfigPatch ? ./. + "/${sourceVersion.major}.${sourceVersion.minor}/no-ldconfig.patch",
   enableGIL ? true,
+  enableDebug ? false,
 
   # pgo (not reproducible) + -fno-semantic-interposition
   # https://docs.python.org/3/using/configure.html#cmdoption-enable-optimizations
@@ -463,6 +464,9 @@ stdenv.mkDerivation (finalAttrs: {
     ++ optionals enableOptimizations [
       "--enable-optimizations"
     ]
+    ++ optionals enableDebug [
+      "--with-pydebug"
+    ]
     ++ optionals (sqlite != null) [
       "--enable-loadable-sqlite-extensions"
     ]
