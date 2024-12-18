From: "Beardhatcode" <git@beardhatcode.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/16] nextcloud: refactor path out of all-packages
Date: Wed, 18 Dec 2024 18:07:37 +0000
Message-ID: <366241.patch.a56d62a7f3a3@nixpkgs.nixlore.dev>
In-Reply-To: <366241@nixpkgs.nixlore.dev>
References: <366241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366241/commits/a56d62a7f3a34b785354a36098b63553a3f0c0bd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bf14b9fdbabca43697531ad6d983b972d189efdc)
---
 pkgs/servers/nextcloud/packages/default.nix |  7 +++----
 pkgs/top-level/all-packages.nix             | 12 +++---------
 2 files changed, 6 insertions(+), 13 deletions(-)

diff --git a/pkgs/servers/nextcloud/packages/default.nix b/pkgs/servers/nextcloud/packages/default.nix
index 7158bf8a2d0a..bc3534b8aefb 100644
--- a/pkgs/servers/nextcloud/packages/default.nix
+++ b/pkgs/servers/nextcloud/packages/default.nix
@@ -6,11 +6,12 @@
   lib,
   pkgs,
   newScope,
-  apps,
   callPackage,
+  ncVersion,
 }:
 
 let
+  apps = lib.importJSON (./. + "/${ncVersion}.json");
   packages =
     self:
     let
@@ -54,6 +55,4 @@ let
     ) generatedJson;
 
 in
-(lib.makeExtensible (_: (lib.makeScope newScope packages))).extend (
-  import ./thirdparty.nix
-)
+(lib.makeExtensible (_: (lib.makeScope newScope packages))).extend (import ./thirdparty.nix)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d4d3d9099884..418976d6c3d2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4555,15 +4555,9 @@ with pkgs;
   inherit (callPackages ../servers/nextcloud {})
     nextcloud28 nextcloud29 nextcloud30;
 
-  nextcloud28Packages = callPackage ../servers/nextcloud/packages {
-    apps = lib.importJSON ../servers/nextcloud/packages/28.json;
-  };
-  nextcloud29Packages = callPackage ../servers/nextcloud/packages {
-    apps = lib.importJSON ../servers/nextcloud/packages/29.json;
-  };
-  nextcloud30Packages = callPackage ../servers/nextcloud/packages {
-    apps = lib.importJSON ../servers/nextcloud/packages/30.json;
-  };
+  nextcloud28Packages = callPackage ../servers/nextcloud/packages { ncVersion = "28"; };
+  nextcloud29Packages = callPackage ../servers/nextcloud/packages { ncVersion = "29"; };
+  nextcloud30Packages = callPackage ../servers/nextcloud/packages { ncVersion = "30"; };
 
 
   nextcloud-client = qt6Packages.callPackage ../applications/networking/nextcloud-client { };
