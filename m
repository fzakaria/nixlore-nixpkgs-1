From: "amesgen" <amesgen@amesgen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] bundlerUpdateScript: format `gemset.nix` with nixfmt
Date: Mon, 17 Mar 2025 20:56:32 +0000
Message-ID: <390765.patch.1cbcf830c3e2@nixpkgs.nixlore.dev>
In-Reply-To: <390765@nixpkgs.nixlore.dev>
References: <390765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390765/commits/1cbcf830c3e2e60e855aa90ee1971c0338fbe729
X-GitHub-Login: StoppingBuck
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
