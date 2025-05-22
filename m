From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sublime_syntax_convertor: Add bundler updater to easily update gems.
Date: Thu, 22 May 2025 20:46:46 +0000
Message-ID: <409895.patch.6cf1923dad62@nixpkgs.nixlore.dev>
In-Reply-To: <409895@nixpkgs.nixlore.dev>
References: <409895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409895/commits/6cf1923dad62aad0df4def53c80b007d93f394c8
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sublime_syntax_convertor/Gemfile.lock |  5 ++---
 pkgs/by-name/su/sublime_syntax_convertor/gemset.nix   |  4 ++--
 pkgs/by-name/su/sublime_syntax_convertor/package.nix  | 11 +++++++++--
 3 files changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/su/sublime_syntax_convertor/Gemfile.lock b/pkgs/by-name/su/sublime_syntax_convertor/Gemfile.lock
index 82c833feb066..1f079d3c6c56 100644
--- a/pkgs/by-name/su/sublime_syntax_convertor/Gemfile.lock
+++ b/pkgs/by-name/su/sublime_syntax_convertor/Gemfile.lock
@@ -4,16 +4,15 @@ GEM
 GEM
   remote: https://rubygems.org/
   specs:
-    plist (3.7.1)
+    plist (3.7.2)
     sublime_syntax_convertor (0.1.0)
       plist
 
 PLATFORMS
   ruby
-  x86_64-linux
 
 DEPENDENCIES
   sublime_syntax_convertor!
 
 BUNDLED WITH
-   2.5.5
+   2.6.6
diff --git a/pkgs/by-name/su/sublime_syntax_convertor/gemset.nix b/pkgs/by-name/su/sublime_syntax_convertor/gemset.nix
index 246a8f8e5297..86122b31f069 100644
--- a/pkgs/by-name/su/sublime_syntax_convertor/gemset.nix
+++ b/pkgs/by-name/su/sublime_syntax_convertor/gemset.nix
@@ -4,10 +4,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0b643i5b7b7galvlb2fc414ifmb78b5lsq47gnvhzl8m27dl559z";
+      sha256 = "0hlaf4b3d8grxm9fqbnam5gwd55wvghl0jyzjd1hc5hirhklaynk";
       type = "gem";
     };
-    version = "3.7.1";
+    version = "3.7.2";
   };
   sublime_syntax_convertor = {
     dependencies = [ "plist" ];
diff --git a/pkgs/by-name/su/sublime_syntax_convertor/package.nix b/pkgs/by-name/su/sublime_syntax_convertor/package.nix
index 869498bfb4ed..2a654168bccb 100644
--- a/pkgs/by-name/su/sublime_syntax_convertor/package.nix
+++ b/pkgs/by-name/su/sublime_syntax_convertor/package.nix
@@ -1,9 +1,16 @@
-{ lib, bundlerApp }:
-bundlerApp {
+{
+  lib,
+  bundlerApp,
+  bundlerUpdateScript,
+}:
+
+bundlerApp rec {
   pname = "sublime_syntax_convertor";
   gemdir = ./.;
   exes = [ "sublime_syntax_convertor" ];
 
+  passthru.updateScript = bundlerUpdateScript pname;
+
   meta = {
     description = "Converts tmLanguage to sublime-syntax";
     homepage = "https://github.com/aziz/SublimeSyntaxConvertor/";
