From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bundlerUpdateScript: remove old gemset.nix and Gemfile.lock before updating
Date: Thu, 18 Jul 2024 23:57:42 +0000
Message-ID: <328296.patch.3acaae9509ef@nixpkgs.nixlore.dev>
In-Reply-To: <328296@nixpkgs.nixlore.dev>
References: <328296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328296/commits/3acaae9509ef628c4f5a9357542a1326503784dc
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/bundler-update-script/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/ruby-modules/bundler-update-script/default.nix b/pkgs/development/ruby-modules/bundler-update-script/default.nix
index 648b246380e6..d0da591b4f51 100644
--- a/pkgs/development/ruby-modules/bundler-update-script/default.nix
+++ b/pkgs/development/ruby-modules/bundler-update-script/default.nix
@@ -18,6 +18,7 @@ let
 
     cd "$gemdir"
 
+    rm -f gemset.nix Gemfile.lock
     export BUNDLE_FORCE_RUBY_PLATFORM=1
     bundler lock --update
     bundix
