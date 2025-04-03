From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixops_unstablePlugins: put removed packages behind allowAliases
Date: Thu, 03 Apr 2025 15:39:14 +0000
Message-ID: <395786.patch.fe7027463d84@nixpkgs.nixlore.dev>
In-Reply-To: <395786@nixpkgs.nixlore.dev>
References: <395786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395786/commits/fe7027463d843de1b5ac94a9b5749f8fa384b6e7
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/nixops/default.nix     | 40 +++++++++++--------
 1 file changed, 23 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/networking/cluster/nixops/default.nix b/pkgs/applications/networking/cluster/nixops/default.nix
index 80b8f6ce03f2..8dc8c1bb8c44 100644
--- a/pkgs/applications/networking/cluster/nixops/default.nix
+++ b/pkgs/applications/networking/cluster/nixops/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  config,
   python3,
   emptyFile,
 }:
@@ -28,23 +29,28 @@ let
     };
 
     plugins =
-      ps: _super: with ps; rec {
-        nixops-digitalocean = callPackage ./plugins/nixops-digitalocean.nix { };
-        nixops-encrypted-links = callPackage ./plugins/nixops-encrypted-links.nix { };
-        nixops-hercules-ci = callPackage ./plugins/nixops-hercules-ci.nix { };
-        nixops-vbox = callPackage ./plugins/nixops-vbox.nix { };
-        nixos-modules-contrib = callPackage ./plugins/nixos-modules-contrib.nix { };
-
-        nixops-aws = throw "nixops-aws was broken and was removed from nixpkgs";
-        nixops-gce = throw "nixops-gce was broken and was removed from nixpkgs";
-        nixops-libvirtd = throw "nixops-libvirtd was broken and was removed from nixpkgs";
-        nixops-hetzner = throw "nixops-hetzner was broken and was removed from nixpkgs";
-        nixops-hetznercloud = throw "nixops-hetznercloud was broken and was removed from nixpkgs";
-
-        # aliases for backwards compatibility
-        nixops-virtd = nixops-libvirtd;
-        nixopsvbox = nixops-vbox;
-      };
+      ps: _super:
+      with ps;
+      (
+        rec {
+          nixops-digitalocean = callPackage ./plugins/nixops-digitalocean.nix { };
+          nixops-encrypted-links = callPackage ./plugins/nixops-encrypted-links.nix { };
+          nixops-hercules-ci = callPackage ./plugins/nixops-hercules-ci.nix { };
+          nixops-vbox = callPackage ./plugins/nixops-vbox.nix { };
+          nixos-modules-contrib = callPackage ./plugins/nixos-modules-contrib.nix { };
+
+          # aliases for backwards compatibility
+          nixopsvbox = nixops-vbox;
+        }
+        // lib.optionalAttrs config.allowAliases rec {
+          nixops-aws = throw "nixops-aws was broken and was removed from nixpkgs";
+          nixops-gce = throw "nixops-gce was broken and was removed from nixpkgs";
+          nixops-libvirtd = throw "nixops-libvirtd was broken and was removed from nixpkgs";
+          nixops-hetzner = throw "nixops-hetzner was broken and was removed from nixpkgs";
+          nixops-hetznercloud = throw "nixops-hetznercloud was broken and was removed from nixpkgs";
+          nixops-virtd = nixops-libvirtd;
+        }
+      );
 
     # We should not reapply the overlay, but it tends to work out. (It's been this way since poetry2nix was dropped.)
     availablePlugins = this.plugins this.python.pkgs this.python.pkgs;
