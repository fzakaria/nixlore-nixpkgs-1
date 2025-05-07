From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatito: Fix broken package
Date: Wed, 07 May 2025 16:16:56 +0000
Message-ID: <404970.patch.72b12e7c03bd@nixpkgs.nixlore.dev>
In-Reply-To: <404970@nixpkgs.nixlore.dev>
References: <404970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404970/commits/72b12e7c03bd8fa52b1eef927cb432a09cf701a7
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

flatito: Update ruby gems

flatito: fix meta section
---
 pkgs/by-name/fl/flatito/Gemfile      |  5 +--
 pkgs/by-name/fl/flatito/Gemfile.lock | 40 +++++++++----------
 pkgs/by-name/fl/flatito/gemset.nix   | 60 +++++++++++++++++-----------
 pkgs/by-name/fl/flatito/package.nix  | 41 +++++--------------
 4 files changed, 68 insertions(+), 78 deletions(-)

diff --git a/pkgs/by-name/fl/flatito/Gemfile b/pkgs/by-name/fl/flatito/Gemfile
index 2581a0cc57ef..3d5c7738c587 100644
--- a/pkgs/by-name/fl/flatito/Gemfile
+++ b/pkgs/by-name/fl/flatito/Gemfile
@@ -1,9 +1,6 @@
-# frozen_string_literal: true
-
 source "https://rubygems.org"
 
-# Specify your gem's dependencies in flatito.gemspec
-gemspec
+gem "flatito"
 
 gem "minitest", "~> 5.25"
 gem "rake", "~> 13.2"
diff --git a/pkgs/by-name/fl/flatito/Gemfile.lock b/pkgs/by-name/fl/flatito/Gemfile.lock
index 915fe61da275..76ea2253fc80 100644
--- a/pkgs/by-name/fl/flatito/Gemfile.lock
+++ b/pkgs/by-name/fl/flatito/Gemfile.lock
@@ -1,27 +1,24 @@
-PATH
-  remote: .
-  specs:
-    flatito (0.1.1)
-      colorize
-
 GEM
   remote: https://rubygems.org/
   specs:
     ast (2.4.3)
     colorize (1.1.0)
-    json (2.10.2)
-    language_server-protocol (3.17.0.4)
+    flatito (0.1.1)
+      colorize
+    json (2.13.2)
+    language_server-protocol (3.17.0.5)
     lint_roller (1.1.0)
     minitest (5.25.5)
-    parallel (1.26.3)
-    parser (3.3.7.2)
+    parallel (1.27.0)
+    parser (3.3.9.0)
       ast (~> 2.4.1)
       racc
+    prism (1.4.0)
     racc (1.8.1)
     rainbow (3.1.1)
-    rake (13.2.1)
-    regexp_parser (2.10.0)
-    rubocop (1.74.0)
+    rake (13.3.0)
+    regexp_parser (2.11.0)
+    rubocop (1.79.2)
       json (~> 2.3)
       language_server-protocol (~> 3.17.0.2)
       lint_roller (~> 1.1.0)
@@ -29,18 +26,19 @@ GEM
       parser (>= 3.3.0.2)
       rainbow (>= 2.2.2, < 4.0)
       regexp_parser (>= 2.9.3, < 3.0)
-      rubocop-ast (>= 1.38.0, < 2.0)
+      rubocop-ast (>= 1.46.0, < 2.0)
       ruby-progressbar (~> 1.7)
       unicode-display_width (>= 2.4.0, < 4.0)
-    rubocop-ast (1.41.0)
+    rubocop-ast (1.46.0)
       parser (>= 3.3.7.2)
-    rubocop-minitest (0.37.1)
+      prism (~> 1.4)
+    rubocop-minitest (0.38.1)
       lint_roller (~> 1.1)
-      rubocop (>= 1.72.1, < 2.0)
+      rubocop (>= 1.75.0, < 2.0)
       rubocop-ast (>= 1.38.0, < 2.0)
-    rubocop-performance (1.24.0)
+    rubocop-performance (1.25.0)
       lint_roller (~> 1.1)
-      rubocop (>= 1.72.1, < 2.0)
+      rubocop (>= 1.75.0, < 2.0)
       rubocop-ast (>= 1.38.0, < 2.0)
     rubocop-rake (0.7.1)
       lint_roller (~> 1.1)
@@ -54,7 +52,7 @@ PLATFORMS
   ruby
 
 DEPENDENCIES
-  flatito!
+  flatito
   minitest (~> 5.25)
   rake (~> 13.2)
   rubocop (~> 1.73)
@@ -63,4 +61,4 @@ DEPENDENCIES
   rubocop-rake (~> 0.7)
 
 BUNDLED WITH
-   2.6.2
+   2.6.9
diff --git a/pkgs/by-name/fl/flatito/gemset.nix b/pkgs/by-name/fl/flatito/gemset.nix
index 2a0430adc56b..c84a4b8b812b 100644
--- a/pkgs/by-name/fl/flatito/gemset.nix
+++ b/pkgs/by-name/fl/flatito/gemset.nix
@@ -24,8 +24,9 @@
     groups = [ "default" ];
     platforms = [ ];
     source = {
-      path = ./.;
-      type = "path";
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "03xmxibb069x0b48mj1sv3appi6x4j7ji2fbfkza1h8lka4qynlz";
+      type = "gem";
     };
     version = "0.1.1";
   };
@@ -34,20 +35,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "01lbdaizhkxmrw4y8j3wpvsryvnvzmg0pfs56c52laq2jgdfmq1l";
+      sha256 = "0s5vklcy2fgdxa9c6da34jbfrqq7xs6mryjglqqb5iilshcg3q82";
       type = "gem";
     };
-    version = "2.10.2";
+    version = "2.13.2";
   };
   language_server-protocol = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0scnz2fvdczdgadvjn0j9d49118aqm3hj66qh8sd2kv6g1j65164";
+      sha256 = "1k0311vah76kg5m6zr7wmkwyk5p2f9d9hyckjpn3xgr83ajkj7px";
       type = "gem";
     };
-    version = "3.17.0.4";
+    version = "3.17.0.5";
   };
   lint_roller = {
     groups = [ "default" ];
@@ -74,10 +75,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1vy7sjs2pgz4i96v5yk9b7aafbffnvq7nn419fgvw55qlavsnsyq";
+      sha256 = "0c719bfgcszqvk9z47w2p8j2wkz5y35k48ywwas5yxbbh3hm3haa";
       type = "gem";
     };
-    version = "1.26.3";
+    version = "1.27.0";
   };
   parser = {
     dependencies = [
@@ -88,10 +89,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0pxnbysqw7qx6wq48mibi6nflpjylxd1nn38l9cl9f70dc3yj7f7";
+      sha256 = "1wl7frfk68q6gsf6q6j32jl5m3yc0b9x8ycxz3hy79miaj9r5mll";
+      type = "gem";
+    };
+    version = "3.3.9.0";
+  };
+  prism = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0gkhpdjib9zi9i27vd9djrxiwjia03cijmd6q8yj2q1ix403w3nw";
       type = "gem";
     };
-    version = "3.3.7.2";
+    version = "1.4.0";
   };
   racc = {
     groups = [ "default" ];
@@ -118,20 +129,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "17850wcwkgi30p7yqh60960ypn7yibacjjha0av78zaxwvd3ijs6";
+      sha256 = "14s4jdcs1a4saam9qmzbsa2bsh85rj9zfxny5z315x3gg0nhkxcn";
       type = "gem";
     };
-    version = "13.2.1";
+    version = "13.3.0";
   };
   regexp_parser = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0qccah61pjvzyyg6mrp27w27dlv6vxlbznzipxjcswl7x3fhsvyb";
+      sha256 = "0h6dq0cy9mrkj8z4d8w0c7r7b6s92fls2pm57p79726ifns7ipfr";
       type = "gem";
     };
-    version = "2.10.0";
+    version = "2.11.0";
   };
   rubocop = {
     dependencies = [
@@ -150,21 +161,24 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "16rp45aygc0djhcsc982rc3r16g3anrlh0dwb8yrc76iswsql4q6";
+      sha256 = "1483x79fsvhc0yvvy62v8c5729x8zri5973icfhw4lkr35yjmx6k";
       type = "gem";
     };
-    version = "1.74.0";
+    version = "1.79.2";
   };
   rubocop-ast = {
-    dependencies = [ "parser" ];
+    dependencies = [
+      "parser"
+      "prism"
+    ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03bwgjbldrxgzcskv3lz7kv2ymccbz0wp1y6wcijix236ynzkvqf";
+      sha256 = "0ar3y8w36am483ynyzg0x8iwhn8h34y8f4agny4lyqcqbfnzd9qd";
       type = "gem";
     };
-    version = "1.41.0";
+    version = "1.46.0";
   };
   rubocop-minitest = {
     dependencies = [
@@ -176,10 +190,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0dhd8s819wsd6wcq30qhcjgwjnprm9njjrxwa0z1jnd86p4c5p6w";
+      sha256 = "10bspwnz1bn2n0hvfgydjymw20xdfb4dxx8qp1b1anyl8f0am5zr";
       type = "gem";
     };
-    version = "0.37.1";
+    version = "0.38.1";
   };
   rubocop-performance = {
     dependencies = [
@@ -191,10 +205,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1da08idjsdclcm9cimjbvd1jz2gm6z62fsc8mywrb0rn7vzkkgg5";
+      sha256 = "1h9flnqk2f3llwf8g0mk0fvzzznfj7hsil3qg88m803pi9b06zbg";
       type = "gem";
     };
-    version = "1.24.0";
+    version = "1.25.0";
   };
   rubocop-rake = {
     dependencies = [
diff --git a/pkgs/by-name/fl/flatito/package.nix b/pkgs/by-name/fl/flatito/package.nix
index 47d2323403d2..6e3c2893b789 100644
--- a/pkgs/by-name/fl/flatito/package.nix
+++ b/pkgs/by-name/fl/flatito/package.nix
@@ -1,44 +1,25 @@
 {
   lib,
-  ruby,
-  buildRubyGem,
   bundlerEnv,
   bundlerUpdateScript,
+  ruby,
 }:
-let
-  deps = bundlerEnv rec {
-    inherit ruby;
-    name = "flatito-${version}";
-    version = "0.1.1";
-    gemdir = ./.;
-    gemset = lib.recursiveUpdate (import ./gemset.nix) {
-      flatito.source = {
-        remotes = [ "https://rubygems.org" ];
-        sha256 = "9f5a8f899a14c1a0fe74cb89288f24ddc47bd5d83ac88ac8023d19b056ecb50f";
-        type = "gem";
-      };
-    };
-  };
-in
 
-buildRubyGem rec {
-  inherit ruby;
-
-  gemName = "flatito";
-  pname = gemName;
-  version = "0.1.1";
+bundlerEnv {
+  pname = "flatito";
+  version = "1.4.5";
 
-  source.sha256 = "sha256-n1qPiZoUwaD+dMuJKI8k3cR71dg6yIrIAj0ZsFbstQ8=";
-  propagatedBuildInputs = [ deps ];
+  inherit ruby;
+  gemdir = ./.;
 
-  passthru.updateScript = bundlerUpdateScript "${pname}";
+  passthru.updateScript = bundlerUpdateScript "flatito";
 
-  meta = with lib; {
+  meta = {
     description = "It allows you to search for a key and get the value and the line number where it is located in YAML and JSON files";
     homepage = "https://github.com/ceritium/flatito";
-    license = licenses.mit;
-    maintainers = with maintainers; [ rucadi ];
-    platforms = platforms.unix;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ rucadi ];
     mainProgram = "flatito";
+    platforms = lib.platforms.unix;
   };
 }
