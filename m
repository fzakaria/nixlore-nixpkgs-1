From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] emacs: let hydra not build epkgs to speed up bumping default Emacs
Date: Sun, 02 Mar 2025 10:36:18 +0000
Message-ID: <386348.patch.f613377b44e8@nixpkgs.nixlore.dev>
In-Reply-To: <386348@nixpkgs.nixlore.dev>
References: <386348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386348/commits/f613377b44e8d9e725b801d53b511ed55ce65ad5
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Emacs 30 fixes two CVEs.  With this patch, bumping default Emacs
version can go to master instead of staging.
---
 pkgs/top-level/aliases.nix         | 1 +
 pkgs/top-level/all-packages.nix    | 4 ----
 pkgs/top-level/packages-config.nix | 4 ++++
 3 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1a516fa3850c..23850496a5a5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -419,6 +419,7 @@ mapAliases {
   emacsMacport = emacs-macport; # Added 2023-08-10
   emacsNativeComp = emacs28NativeComp; # Added 2022-06-08
   emacsWithPackages = throw "'emacsWithPackages' has been renamed to/replaced by 'emacs.pkgs.withPackages'"; # Converted to throw 2024-10-17
+  emacsPackages = emacs.pkgs; # Added 2025-03-02
 
   EmptyEpsilon = empty-epsilon; # Added 2024-07-14
   enyo-doom = enyo-launcher; # Added 2022-09-09
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ba2d6be341c9..f0d638ddbe34 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13194,10 +13194,6 @@ with pkgs;
     pkgs' = pkgs;  # default pkgs used for bootstrapping the emacs package set
   };
 
-  # This alias should live in aliases.nix but that would cause Hydra not to evaluate/build the packages.
-  # If you turn this into "real" alias again, please add it to pkgs/top-level/packages-config.nix again too
-  emacsPackages = emacs.pkgs // { __recurseIntoDerivationForReleaseJobs = true; };
-
   epick = callPackage ../applications/graphics/epick {
     inherit (darwin.apple_sdk.frameworks) AppKit;
   };
diff --git a/pkgs/top-level/packages-config.nix b/pkgs/top-level/packages-config.nix
index 0927833509f0..c22ec05b724a 100644
--- a/pkgs/top-level/packages-config.nix
+++ b/pkgs/top-level/packages-config.nix
@@ -36,6 +36,10 @@
         compiler = recurseIntoAttrs super.haskell.compiler;
       };
 
+      # emacsPackages is an alias for emacs.pkgs
+      # Re-introduce emacsPackages here so that emacs.pkgs can be searched.
+      emacsPackages = emacs.pkgs;
+
       # minimal-bootstrap packages aren't used for anything but bootstrapping our
       # stdenv. They should not be used for any other purpose and therefore not
       # show up in search results or repository tracking services that consume our
