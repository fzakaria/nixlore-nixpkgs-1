From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bundlerUpdateScript: force bundler to use ruby platform
Date: Thu, 18 Jul 2024 23:57:41 +0000
Message-ID: <328296.patch.3b3cf8194cf2@nixpkgs.nixlore.dev>
In-Reply-To: <328296@nixpkgs.nixlore.dev>
References: <328296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328296/commits/3b3cf8194cf2e8f0eca3c14e1699ae276d172c36
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/bundler-update-script/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/ruby-modules/bundler-update-script/default.nix b/pkgs/development/ruby-modules/bundler-update-script/default.nix
index 5d5ebfabce0e..648b246380e6 100644
--- a/pkgs/development/ruby-modules/bundler-update-script/default.nix
+++ b/pkgs/development/ruby-modules/bundler-update-script/default.nix
@@ -18,6 +18,7 @@ let
 
     cd "$gemdir"
 
+    export BUNDLE_FORCE_RUBY_PLATFORM=1
     bundler lock --update
     bundix
   '';
