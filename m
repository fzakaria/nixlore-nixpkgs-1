From: "Sirio Balmelli" <sirio@b-ad.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] foundationdb: 7.3.42 -> 7.3.62
Date: Mon, 03 Feb 2025 12:45:05 +0000
Message-ID: <379091.patch.a88d2a5c5493@nixpkgs.nixlore.dev>
In-Reply-To: <379091@nixpkgs.nixlore.dev>
References: <379091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379091/commits/a88d2a5c549388743893f99e5bc449cf5f815acc
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WIP: still segfaults
---
 pkgs/servers/foundationdb/cmake.nix   | 3 ++-
 pkgs/servers/foundationdb/default.nix | 5 +++--
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/foundationdb/cmake.nix b/pkgs/servers/foundationdb/cmake.nix
index e8246a7813d2..48e41ce1b5d1 100644
--- a/pkgs/servers/foundationdb/cmake.nix
+++ b/pkgs/servers/foundationdb/cmake.nix
@@ -13,7 +13,7 @@
   toml11,
   jemalloc,
   doctest,
-
+  zlib,
   gccStdenv,
   llvmPackages,
   useClang ? false,
@@ -58,6 +58,7 @@ let
         msgpack-cxx
         toml11
         jemalloc
+        zlib
       ];
 
       checkInputs = [ doctest ];
diff --git a/pkgs/servers/foundationdb/default.nix b/pkgs/servers/foundationdb/default.nix
index 28565da9bf86..8d4cf3408aa0 100644
--- a/pkgs/servers/foundationdb/default.nix
+++ b/pkgs/servers/foundationdb/default.nix
@@ -17,6 +17,7 @@
   toml11,
   jemalloc,
   doctest,
+  zlib,
 
   nixosTests,
 }@args:
@@ -26,8 +27,8 @@ let
 in
 {
   foundationdb73 = cmakeBuild {
-    version = "7.3.42";
-    hash = "sha256-jQcm+HLai5da2pZZ7iLdN6fpQZxf5+/kkfv9OSXQ57c=";
+    version = "7.3.62";
+    hash = "sha256-tPB/jJbdC11wQvPOI5KtlpQgw9yVLBhxABGgDSBpwBU=";
     boost = boost186;
     ssl = openssl;
 
