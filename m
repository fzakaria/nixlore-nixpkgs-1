From: "Avraham Appel" <aappel248@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rubyPackages.libv8: drop
Date: Tue, 01 Apr 2025 02:39:09 +0000
Message-ID: <395060.patch.6255fd3027fb@nixpkgs.nixlore.dev>
In-Reply-To: <395060@nixpkgs.nixlore.dev>
References: <395060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395060/commits/6255fd3027fb78ac5691358f8593f1976887377f
X-GitHub-Login: avrahamappel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This gem was removed in 7cb7252f4ad8becf90a84a3bab5755a95a874d78, but it
was still present in the Gemfile, so it got re-added when I ran the
bundler script
---
 pkgs/development/ruby-modules/with-packages/Gemfile |  1 -
 pkgs/top-level/ruby-packages.nix                    | 10 ----------
 2 files changed, 11 deletions(-)

diff --git a/pkgs/development/ruby-modules/with-packages/Gemfile b/pkgs/development/ruby-modules/with-packages/Gemfile
index 99d59f734563..87ae567585b1 100644
--- a/pkgs/development/ruby-modules/with-packages/Gemfile
+++ b/pkgs/development/ruby-modules/with-packages/Gemfile
@@ -86,7 +86,6 @@ gem 'jekyll-webmention_io'
 gem 'jmespath'
 gem 'jwt'
 gem 'kramdown-rfc2629'
-gem 'libv8'
 gem 'libxml-ruby'
 gem 'mail'
 gem 'magic'
diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index 85a7128b0268..884c46e1b077 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -2392,16 +2392,6 @@
     };
     version = "3.17.0.4";
   };
-  libv8 = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0kd4d5x9sxsbpbsk4xp66rxbmj2x3iglwirqws56wp7dzf7cd978";
-      type = "gem";
-    };
-    version = "8.4.255.0.1";
-  };
   libxml-ruby = {
     groups = [ "default" ];
     platforms = [ ];
