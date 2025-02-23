From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcdio: Add --undefined-version to fix FreeBSD build
Date: Sun, 23 Feb 2025 09:36:42 +0000
Message-ID: <384469.patch.8f22341605dc@nixpkgs.nixlore.dev>
In-Reply-To: <384469@nixpkgs.nixlore.dev>
References: <384469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384469/commits/8f22341605dc479276e096216f099ff5348f4407
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reprted upstream; see comment
---
 pkgs/development/libraries/libcdio/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libcdio/default.nix b/pkgs/development/libraries/libcdio/default.nix
index 51a94bab3ce2..d51dba1fe013 100644
--- a/pkgs/development/libraries/libcdio/default.nix
+++ b/pkgs/development/libraries/libcdio/default.nix
@@ -58,9 +58,14 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  env = lib.optionalAttrs stdenv.cc.isGNU {
-    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
-  };
+  env =
+    lib.optionalAttrs stdenv.cc.isGNU {
+      NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
+    }
+    // lib.optionalAttrs stdenv.cc.bintools.isLLVM {
+      # https://github.com/libcdio/libcdio/issues/20
+      NIX_LDFLAGS = "--undefined-version";
+    };
 
   doCheck = !stdenv.hostPlatform.isDarwin;
 
