From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] postgresql: make icu optional
Date: Fri, 22 Nov 2024 19:45:56 +0000
Message-ID: <358238.patch.5f7a1e814c23@nixpkgs.nixlore.dev>
In-Reply-To: <358238@nixpkgs.nixlore.dev>
References: <358238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358238/commits/5f7a1e814c233c4aced75f51725509e87b11970a
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/generic.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index c5018c5a9259..c831bff49b2f 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -17,7 +17,6 @@ let
       # runtime dependencies
       , darwin
       , glibc
-      , icu
       , libuuid
       , libxml2
       , lz4
@@ -51,6 +50,10 @@ let
       , gssSupport ? with stdenv.hostPlatform; !isWindows && !isStatic
       , libkrb5
 
+      # icu
+      , icuSupport ? true
+      , icu
+
       # JIT
       , jitSupport # not default on purpose, this is set via "_jit or not" attributes
       , llvmPackages
@@ -129,9 +132,9 @@ let
       readline
       openssl
       (libxml2.override {enableHttp = true;})
-      icu
       libuuid
     ]
+      ++ lib.optionals icuSupport [ icu ]
       ++ lib.optionals jitSupport [ llvmPackages.llvm ]
       ++ lib.optionals lz4Enabled [ lz4 ]
       ++ lib.optionals zstdEnabled [ zstd ]
@@ -162,10 +165,10 @@ let
     env.CFLAGS = "-fdata-sections -ffunction-sections"
       + (if stdenv'.cc.isClang then " -flto" else " -fmerge-constants -Wl,--gc-sections");
 
-    configureFlags = [
+    configureFlags = let inherit (lib) withFeature; in [
       "--with-openssl"
       "--with-libxml"
-      "--with-icu"
+      (withFeature icuSupport "icu")
       "--sysconfdir=/etc"
       "--with-system-tzdata=${tzdata}/share/zoneinfo"
       "--enable-debug"
