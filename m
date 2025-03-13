From: "amesgen" <amesgen@amesgen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/90] bundlerUpdateScript: format `gemset.nix` with nixfmt
Date: Thu, 13 Mar 2025 03:11:30 +0000
Message-ID: <389419.patch.1cbcf830c3e2@nixpkgs.nixlore.dev>
In-Reply-To: <389419@nixpkgs.nixlore.dev>
References: <389419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389419/commits/1cbcf830c3e2e60e855aa90ee1971c0338fbe729
X-GitHub-Login: 0xTheFr34k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3c85958fdc1b8cdd0976902b8e386dde5844690f)
---
 .../development/ruby-modules/bundler-update-script/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/ruby-modules/bundler-update-script/default.nix b/pkgs/development/ruby-modules/bundler-update-script/default.nix
index 037aeef4a0e7..2135e42a2279 100644
--- a/pkgs/development/ruby-modules/bundler-update-script/default.nix
+++ b/pkgs/development/ruby-modules/bundler-update-script/default.nix
@@ -7,6 +7,7 @@
   coreutils,
   git,
   nix,
+  nixfmt-rfc-style,
 }:
 
 attrPath:
@@ -21,6 +22,7 @@ let
         coreutils
         git
         nix
+        nixfmt-rfc-style
       ]
     }
     set -o errexit
@@ -39,6 +41,7 @@ let
     export BUNDLE_FORCE_RUBY_PLATFORM=1
     bundler lock --update
     bundix
+    nixfmt gemset.nix
   '';
 in
 [
