From: "Keegan Carruthers-Smith" <keegan.csmith@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_tree-from-tags:_fix_build_failure_by_updating_tagli?= =?utf-8?q?b-ruby_0.7.1_=E2=86=92_2.0.0?=
Date: Mon, 26 May 2025 12:55:38 +0000
Message-ID: <411105.patch.47aeea7d70fd@nixpkgs.nixlore.dev>
In-Reply-To: <411105@nixpkgs.nixlore.dev>
References: <411105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411105/commits/47aeea7d70fda579df1208df971d3140b4ffa857
X-GitHub-Login: keegancsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package was failing to build due to compilation errors in the
taglib-ruby native extension. This only started happening to me when
upgrading to 25.05.
---
 pkgs/by-name/tr/tree-from-tags/Gemfile.lock | 2 +-
 pkgs/by-name/tr/tree-from-tags/gemset.nix   | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-from-tags/Gemfile.lock b/pkgs/by-name/tr/tree-from-tags/Gemfile.lock
index 0ae90c1aebbe..45c3bf8ed206 100644
--- a/pkgs/by-name/tr/tree-from-tags/Gemfile.lock
+++ b/pkgs/by-name/tr/tree-from-tags/Gemfile.lock
@@ -1,7 +1,7 @@
 GEM
   remote: https://rubygems.org/
   specs:
-    taglib-ruby (0.7.1)
+    taglib-ruby (2.0.0)
 
 PLATFORMS
   ruby
diff --git a/pkgs/by-name/tr/tree-from-tags/gemset.nix b/pkgs/by-name/tr/tree-from-tags/gemset.nix
index 67fd0af05823..b649868bc55c 100644
--- a/pkgs/by-name/tr/tree-from-tags/gemset.nix
+++ b/pkgs/by-name/tr/tree-from-tags/gemset.nix
@@ -2,9 +2,9 @@
   taglib-ruby = {
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0r8g7zdncc6243d000jn0grc1n70rn9mx16vggy3q7c4wgsa37xi";
+      sha256 = "sha256-UbkPI6std1khoJdpD8x3K1AJ9gsfkT7k9As6mv7Msa4=";
       type = "gem";
     };
-    version = "0.7.1";
+    version = "2.0.0";
   };
 }
