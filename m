From: "Kosyrev Serge" <kosyrev.serge@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixops_plugged: attrset of nixops builds, with varying plugin sets included
Date: Thu, 18 Jan 2024 21:47:10 +0000
Message-ID: <281883.patch.aa7fecee66fe@nixpkgs.nixlore.dev>
In-Reply-To: <281883@nixpkgs.nixlore.dev>
References: <281883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281883/commits/aa7fecee66fe89b7a771fdeddea57344d57d9173
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/nixops/default.nix     | 36 ++++++++++++-------
 pkgs/top-level/all-packages.nix               |  4 ++-
 2 files changed, 27 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/networking/cluster/nixops/default.nix b/pkgs/applications/networking/cluster/nixops/default.nix
index 3fef75313b00..6aa06053b1a8 100644
--- a/pkgs/applications/networking/cluster/nixops/default.nix
+++ b/pkgs/applications/networking/cluster/nixops/default.nix
@@ -1,4 +1,4 @@
-{ python3 }:
+{ lib, python3 }:
 
 let
   python = python3.override {
@@ -43,14 +43,26 @@ let
       inherit withPlugins python;
     };
   }));
-in withPlugins (ps: [
-  ps.nixops-aws
-  ps.nixops-digitalocean
-  ps.nixops-encrypted-links
-  ps.nixops-gce
-  ps.nixops-hercules-ci
-  ps.nixops-hetzner
-  ps.nixops-hetznercloud
-  ps.nixops-libvirtd
-  ps.nixops-vbox
-])
+in lib.mapAttrs
+  (name: plugnames: withPlugins (ps: map (k: builtins.getAttr k ps) plugnames) )
+  {
+    minimal      = [];
+    aws          = [ "nixops-aws" ];
+    digitalocean = [ "nixops-digitalocean" ];
+    gce          = [ "nixops-gce" ];
+    hercules-ci  = [ "nixops-hercules-ci" ];
+    hetzner      = [ "nixops-hetzner" "nixops-hetznercloud" ];
+    libvirtd     = [ "nixops-libvirtd" ];
+    vbox         = [ "nixops-vbox" ];
+    full         = [
+      "nixops-aws"
+      "nixops-digitalocean"
+      "nixops-encrypted-links"
+      "nixops-gce"
+      "nixops-hercules-ci"
+      "nixops-hetzner"
+      "nixops-hetznercloud"
+      "nixops-libvirtd"
+      "nixops-vbox"
+    ];
+  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1696417e444e..51c026aab8e1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -40523,7 +40523,9 @@ with pkgs;
 
   nixStatic = pkgsStatic.nix;
 
-  nixops_unstable = callPackage ../applications/networking/cluster/nixops { };
+  nixops_plugged = callPackage ../applications/networking/cluster/nixops { };
+
+  nixops_unstable = nixops_plugged.full;
 
   /*
     Evaluate a NixOS configuration using this evaluation of Nixpkgs.
