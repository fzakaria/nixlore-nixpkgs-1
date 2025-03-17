From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-changelog-generator: Update gems and added faraday-retry gem
Date: Mon, 17 Mar 2025 16:08:17 +0000
Message-ID: <390707.patch.8fb9104be2af@nixpkgs.nixlore.dev>
In-Reply-To: <390707@nixpkgs.nixlore.dev>
References: <390707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390707/commits/8fb9104be2afb40b711db56ff49d5ed9591d6ee2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/github-changelog-generator/Gemfile  |  2 ++
 .../github-changelog-generator/Gemfile.lock   | 15 ++++----
 .../github-changelog-generator/gemset.nix     | 35 ++++++++++++-------
 3 files changed, 34 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/tools/github-changelog-generator/Gemfile b/pkgs/development/tools/github-changelog-generator/Gemfile
index 13106b879db9..fe01b2789b27 100644
--- a/pkgs/development/tools/github-changelog-generator/Gemfile
+++ b/pkgs/development/tools/github-changelog-generator/Gemfile
@@ -2,3 +2,5 @@
 source "https://rubygems.org"
 
 gem "github_changelog_generator", "1.16.4"
+
+gem "faraday-retry", "~> 2.2"
diff --git a/pkgs/development/tools/github-changelog-generator/Gemfile.lock b/pkgs/development/tools/github-changelog-generator/Gemfile.lock
index be3406034586..4afc5cde83e6 100644
--- a/pkgs/development/tools/github-changelog-generator/Gemfile.lock
+++ b/pkgs/development/tools/github-changelog-generator/Gemfile.lock
@@ -1,7 +1,7 @@
 GEM
   remote: https://rubygems.org/
   specs:
-    activesupport (8.0.1)
+    activesupport (8.0.2)
       base64
       benchmark (>= 0.3)
       bigdecimal
@@ -22,7 +22,7 @@ GEM
       io-event (~> 1.9)
       metrics (~> 0.12)
       traces (~> 0.15)
-    async-http (0.87.0)
+    async-http (0.88.0)
       async (>= 2.10.2)
       async-pool (~> 0.9)
       io-endpoint (~> 0.14)
@@ -55,6 +55,8 @@ GEM
       faraday (>= 0.8)
     faraday-net_http (3.4.0)
       net-http (>= 0.5.0)
+    faraday-retry (2.2.1)
+      faraday (~> 2.0)
     fiber-annotation (0.2.0)
     fiber-local (1.1.0)
       fiber-storage
@@ -71,12 +73,12 @@ GEM
     i18n (1.14.7)
       concurrent-ruby (~> 1.0)
     io-endpoint (0.15.2)
-    io-event (1.9.0)
+    io-event (1.10.0)
     io-stream (0.6.1)
-    json (2.10.1)
+    json (2.10.2)
     logger (1.6.6)
     metrics (0.12.2)
-    minitest (5.25.4)
+    minitest (5.25.5)
     multi_json (1.15.0)
     net-http (0.6.0)
       uri
@@ -85,7 +87,7 @@ GEM
       sawyer (~> 0.9)
     protocol-hpack (1.5.1)
     protocol-http (0.49.0)
-    protocol-http1 (0.30.0)
+    protocol-http1 (0.31.0)
       protocol-http (~> 0.22)
     protocol-http2 (0.22.1)
       protocol-hpack (~> 1.4)
@@ -106,6 +108,7 @@ PLATFORMS
   ruby
 
 DEPENDENCIES
+  faraday-retry (~> 2.2)
   github_changelog_generator (= 1.16.4)
 
 BUNDLED WITH
diff --git a/pkgs/development/tools/github-changelog-generator/gemset.nix b/pkgs/development/tools/github-changelog-generator/gemset.nix
index 848cb5e34aec..9cdfdb1aac8b 100644
--- a/pkgs/development/tools/github-changelog-generator/gemset.nix
+++ b/pkgs/development/tools/github-changelog-generator/gemset.nix
@@ -18,10 +18,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0drfj44a16r86clrrqz3vqmg93qri6bqghjm21ac6jn2853cfnzx";
+      sha256 = "0pm40y64wfc50a9sj87kxvil2102rmpdcbv82zf0r40vlgdwsrc5";
       type = "gem";
     };
-    version = "8.0.1";
+    version = "8.0.2";
   };
   addressable = {
     dependencies = [ "public_suffix" ];
@@ -67,10 +67,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "100s02s6cxzccsr5fdvi4yx7fzscps429mnaabiiwyxpggdz0pzv";
+      sha256 = "169g87mad9dgic11ggv7k3syiibhj3pavimp12r87wh60qzp8s65";
       type = "gem";
     };
-    version = "0.87.0";
+    version = "0.88.0";
   };
   async-http-faraday = {
     dependencies = [
@@ -209,6 +209,17 @@
     };
     version = "3.4.0";
   };
+  faraday-retry = {
+    dependencies = [ "faraday" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "023ncwlagnf2irx2ckyj1pg1f1x436jgr4a5y45mih298p8zwij1";
+      type = "gem";
+    };
+    version = "2.2.1";
+  };
   fiber-annotation = {
     groups = [ "default" ];
     platforms = [ ];
@@ -286,10 +297,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1hag7zbmsvkbmv0486bxqvnngym4mhsj32aywwmklr5d21k2n9jc";
+      sha256 = "1p79w29pkmql5mi9d2wqpjfn1cqy8fdxkidk9m4bia5106zzbqg4";
       type = "gem";
     };
-    version = "1.9.0";
+    version = "1.10.0";
   };
   io-stream = {
     groups = [ "default" ];
@@ -306,10 +317,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1p4l5ycdxfsr8b51gnvlvhq6s21vmx9z4x617003zbqv3bcqmj6x";
+      sha256 = "01lbdaizhkxmrw4y8j3wpvsryvnvzmg0pfs56c52laq2jgdfmq1l";
       type = "gem";
     };
-    version = "2.10.1";
+    version = "2.10.2";
   };
   logger = {
     groups = [ "default" ];
@@ -336,10 +347,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0izrg03wn2yj3gd76ck7ifbm9h2kgy8kpg4fk06ckpy4bbicmwlw";
+      sha256 = "0mn7q9yzrwinvfvkyjiz548a4rmcwbmz2fn9nyzh4j1snin6q6rr";
       type = "gem";
     };
-    version = "5.25.4";
+    version = "5.25.5";
   };
   multi_json = {
     groups = [ "default" ];
@@ -402,10 +413,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0sn3r9rzkwxwix1c8af1njwzxf1nmhn0xmi39pz0jsfa9hd9d4ll";
+      sha256 = "1hswv4333bcmz6n11rk2rba97lhp8jish6a0h9ah5l9p7rlr79dl";
       type = "gem";
     };
-    version = "0.30.0";
+    version = "0.31.0";
   };
   protocol-http2 = {
     dependencies = [
