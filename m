From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tilemaker: fix build with Boost 1.86+
Date: Sat, 29 Mar 2025 22:38:29 +0000
Message-ID: <394450.patch.37667218ab4e@nixpkgs.nixlore.dev>
In-Reply-To: <394450@nixpkgs.nixlore.dev>
References: <394450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394450/commits/37667218ab4e384d9530a4d5fd4eb91580189e84
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tilemaker/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ti/tilemaker/package.nix b/pkgs/by-name/ti/tilemaker/package.nix
index 02316a1b9a0c..6a3a6b0ee26c 100644
--- a/pkgs/by-name/ti/tilemaker/package.nix
+++ b/pkgs/by-name/ti/tilemaker/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   buildPackages,
+  fetchpatch,
   cmake,
   installShellFiles,
   boost,
@@ -26,6 +27,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-rB5oP03yaIzklwkGsIeS9ELbHOY9AObwjRrK9HBQFI4=";
   };
 
+  patches = [
+    # fixes for Boost 1.86
+    (fetchpatch {
+      url = "https://github.com/systemed/tilemaker/commit/6509f0cf50943a90b36b5c6802118b72124b1e7a.patch";
+      hash = "sha256-C4aCUGTTUtY24oARihMnljjRbw80xRdMUyvu/b1Nsdw=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace src/options_parser.cpp \
       --replace-fail "config.json" "$out/share/tilemaker/config-openmaptiles.json" \
