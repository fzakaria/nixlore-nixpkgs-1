From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform-landscape: 0.2.1 -> 0.3.4
Date: Mon, 17 Mar 2025 14:16:39 +0000
Message-ID: <390683.patch.17459128b44a@nixpkgs.nixlore.dev>
In-Reply-To: <390683@nixpkgs.nixlore.dev>
References: <390683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390683/commits/17459128b44a63eee1ec373b2d14a43e7f37c215
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/terraform-landscape/Gemfile       |  1 +
 .../cluster/terraform-landscape/Gemfile.lock  | 16 +++++----
 .../cluster/terraform-landscape/gemset.nix    | 34 +++++++++++++------
 3 files changed, 34 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform-landscape/Gemfile b/pkgs/applications/networking/cluster/terraform-landscape/Gemfile
index c4f9a5511de9..38ea0aec7f43 100644
--- a/pkgs/applications/networking/cluster/terraform-landscape/Gemfile
+++ b/pkgs/applications/networking/cluster/terraform-landscape/Gemfile
@@ -1,2 +1,3 @@
 source 'https://rubygems.org'
 gem 'terraform_landscape'
+gem 'abbrev'
diff --git a/pkgs/applications/networking/cluster/terraform-landscape/Gemfile.lock b/pkgs/applications/networking/cluster/terraform-landscape/Gemfile.lock
index 7307d8a33f3c..90e90dcc3f66 100644
--- a/pkgs/applications/networking/cluster/terraform-landscape/Gemfile.lock
+++ b/pkgs/applications/networking/cluster/terraform-landscape/Gemfile.lock
@@ -1,25 +1,27 @@
 GEM
   remote: https://rubygems.org/
   specs:
+    abbrev (0.1.2)
     colorize (0.8.1)
-    commander (4.4.6)
-      highline (~> 1.7.2)
-    diffy (3.2.1)
-    highline (1.7.10)
+    commander (4.6.0)
+      highline (~> 2.0.0)
+    diffy (3.4.3)
+    highline (2.0.3)
     polyglot (0.3.5)
-    terraform_landscape (0.2.1)
+    terraform_landscape (0.3.4)
       colorize (~> 0.7)
       commander (~> 4.4)
       diffy (~> 3.0)
       treetop (~> 1.6)
-    treetop (1.6.10)
+    treetop (1.6.14)
       polyglot (~> 0.3)
 
 PLATFORMS
   ruby
 
 DEPENDENCIES
+  abbrev
   terraform_landscape
 
 BUNDLED WITH
-   2.1.4
+   2.6.2
diff --git a/pkgs/applications/networking/cluster/terraform-landscape/gemset.nix b/pkgs/applications/networking/cluster/terraform-landscape/gemset.nix
index 9b3dafac6340..2f67a79e60a1 100644
--- a/pkgs/applications/networking/cluster/terraform-landscape/gemset.nix
+++ b/pkgs/applications/networking/cluster/terraform-landscape/gemset.nix
@@ -1,5 +1,7 @@
 {
   colorize = {
+    groups = [ "default" ];
+    platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
       sha256 = "133rqj85n400qk6g3dhf2bmfws34mak1wqihvh3bgy9jhajw580b";
@@ -9,30 +11,38 @@
   };
   commander = {
     dependencies = [ "highline" ];
+    groups = [ "default" ];
+    platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "11sd2sb0id2dbxkv4pvymdiia1xxhms45kh4nr8mryqybad0fwwf";
+      sha256 = "1n8k547hqq9hvbyqbx2qi08g0bky20bbjca1df8cqq5frhzxq7bx";
       type = "gem";
     };
-    version = "4.4.6";
+    version = "4.6.0";
   };
   diffy = {
+    groups = [ "default" ];
+    platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "119imrkn01agwhx5raxhknsi331y5i4yda7r0ws0an6905ximzjg";
+      sha256 = "19xaz5qmw0kg1rdsjh13vk7674bpcmjy6cnddx1cvl80vgkvjr22";
       type = "gem";
     };
-    version = "3.2.1";
+    version = "3.4.3";
   };
   highline = {
+    groups = [ "default" ];
+    platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "01ib7jp85xjc4gh4jg0wyzllm46hwv8p0w1m4c75pbgi41fps50y";
+      sha256 = "0yclf57n2j3cw8144ania99h1zinf8q3f5zrhqa754j6gl95rp9d";
       type = "gem";
     };
-    version = "1.7.10";
+    version = "2.0.3";
   };
   polyglot = {
+    groups = [ "default" ];
+    platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
       sha256 = "1bqnxwyip623d8pr29rg6m8r0hdg08fpr2yb74f46rn1wgsnxmjr";
@@ -47,20 +57,24 @@
       "diffy"
       "treetop"
     ];
+    groups = [ "default" ];
+    platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1i93pih7r6zcqpjhsmvkpfkgbh0l66c60i6fkiymq7vy2xd6wnns";
+      sha256 = "1lcsqasn8k2i6kxy9sv76mvf8s60qkdg3a3sb5shj6lvh2dk8n8s";
       type = "gem";
     };
-    version = "0.2.1";
+    version = "0.3.4";
   };
   treetop = {
     dependencies = [ "polyglot" ];
+    groups = [ "default" ];
+    platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0g31pijhnv7z960sd09lckmw9h8rs3wmc8g4ihmppszxqm99zpv7";
+      sha256 = "1m5fqy7vq6y7bgxmw7jmk7y6pla83m16p7lb41lbqgg53j8x2cds";
       type = "gem";
     };
-    version = "1.6.10";
+    version = "1.6.14";
   };
 }
