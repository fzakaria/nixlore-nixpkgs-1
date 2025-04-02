From: "Someone" <else@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud30Packages: restore .override { apps = ...; } support
Date: Wed, 02 Apr 2025 07:36:02 +0000
Message-ID: <395411.patch.d6ebcd6cc134@nixpkgs.nixlore.dev>
In-Reply-To: <395411@nixpkgs.nixlore.dev>
References: <395411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395411/commits/d6ebcd6cc134ae643484c515c069fe50336ce0b0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Users may wish to extend or replace the JSON manifest used by nextcloudXXPackages without maintaining a Nixpkgs fork. Keeping the `apps` argument makes it possible

(cherry picked from commit 1e70da0cde827bbc4f845266e3daffa69c089e2c)
---
 pkgs/servers/nextcloud/packages/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/nextcloud/packages/default.nix b/pkgs/servers/nextcloud/packages/default.nix
index 7e0c19c5a60a..ab4aaaec1149 100644
--- a/pkgs/servers/nextcloud/packages/default.nix
+++ b/pkgs/servers/nextcloud/packages/default.nix
@@ -6,13 +6,13 @@
   lib,
   pkgs,
   newScope,
+  apps ? lib.importJSON (./. + "/${ncVersion}.json"), # Support out-of-tree overrides
   callPackage,
   ncVersion,
   nextcloud-notify_push,
 }:
 
 let
-  apps = lib.importJSON (./. + "/${ncVersion}.json");
   packages =
     self:
     let
