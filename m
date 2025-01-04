From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] netlify-cli: Pin to nodejs_20
Date: Sat, 04 Jan 2025 00:27:50 +0000
Message-ID: <370761.patch.097be59b2a8f@nixpkgs.nixlore.dev>
In-Reply-To: <370761@nixpkgs.nixlore.dev>
References: <370761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370761/commits/097be59b2a8fd1b358b4b129ee0cf4d0b7b38e2a
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a node gyp compilation failure
---
 pkgs/development/web/netlify-cli/default.nix | 3 +++
 pkgs/top-level/all-packages.nix              | 4 +++-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/web/netlify-cli/default.nix b/pkgs/development/web/netlify-cli/default.nix
index 6a7897307246..653c4c0f0649 100644
--- a/pkgs/development/web/netlify-cli/default.nix
+++ b/pkgs/development/web/netlify-cli/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   lib,
   nix-update-script,
+  nodejs,
   pkg-config,
   vips,
 }:
@@ -21,6 +22,8 @@ buildNpmPackage rec {
 
   npmDepsHash = "sha256-pJaNdR9jyFSdfE+yLnQn9/Gbq2CbH6y3aEVbpg3Ft/o=";
 
+  inherit nodejs;
+
   buildInputs = [ vips ];
   nativeBuildInputs = [ pkg-config ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3dbd8ab633b6..a0936fa097f9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4405,7 +4405,9 @@ with pkgs;
     };
   });
 
-  netlify-cli = callPackage ../development/web/netlify-cli { };
+  netlify-cli = callPackage ../development/web/netlify-cli {
+    nodejs = nodejs_20;
+  };
 
   netpbm = callPackage ../tools/graphics/netpbm { };
 
