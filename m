From: "Michael Schneider" <michi@aegidien.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql: remove withoutJit passthru
Date: Thu, 31 Oct 2024 18:19:35 +0000
Message-ID: <352679.patch.7228f60dc956@nixpkgs.nixlore.dev>
In-Reply-To: <352679@nixpkgs.nixlore.dev>
References: <352679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352679/commits/7228f60dc956bd3f401d8a7fc2980972d125bf64
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/databases/postgresql.nix |  2 +-
 pkgs/servers/sql/postgresql/generic.nix       | 23 +++++++------------
 2 files changed, 9 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index ceaccde813a0..a1525c6cd8b8 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -38,7 +38,7 @@ let
       #     package = pkgs.postgresql_<major>;
       #   };
       # works.
-      base = if cfg.enableJIT then cfg.package.withJIT else cfg.package.withoutJIT;
+      base = if cfg.enableJIT then cfg.package.withJIT else cfg.package;
     in
     if cfg.extraPlugins == []
       then base
diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index decaedc5f85f..db6715b02359 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -252,17 +252,13 @@ let
 
     passthru = let
       this = self.callPackage generic args;
-      jitToggle = this.override {
-        jitSupport = !jitSupport;
-      };
     in
     {
       inherit dlSuffix;
 
       psqlSchema = lib.versions.major version;
 
-      withJIT = if jitSupport then this else jitToggle;
-      withoutJIT = if jitSupport then jitToggle else this;
+      withJIT = this.override { jitSupport = true; };
 
       pkgs = let
         scope = {
@@ -347,16 +343,13 @@ let
 
     pathsToLink = ["/"];
 
-    passthru.version = postgresql.version;
-    passthru.psqlSchema = postgresql.psqlSchema;
-    passthru.withJIT = postgresqlWithPackages {
-      inherit buildEnv;
-      postgresql = postgresql.withJIT;
-    } f;
-    passthru.withoutJIT = postgresqlWithPackages {
-      inherit buildEnv;
-      postgresql = postgresql.withoutJIT;
-    } f;
+    passthru = {
+      inherit (postgresql) version psqlSchema;
+      withJIT = postgresqlWithPackages {
+        inherit buildEnv;
+        postgresql = postgresql.withJIT;
+      } f;
+    };
   };
 
 in
