From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tree-from-tags: pin to ruby_3_1
Date: Wed, 06 Nov 2024 13:00:37 +0000
Message-ID: <354014.patch.17934161dfd9@nixpkgs.nixlore.dev>
In-Reply-To: <354014@nixpkgs.nixlore.dev>
References: <354014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354014/commits/17934161dfd9d38392aa303bcfaff20b9c6d4424
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-from-tags/gemset.nix  | 2 +-
 pkgs/by-name/tr/tree-from-tags/package.nix | 2 +-
 pkgs/top-level/all-packages.nix            | 4 ++++
 3 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-from-tags/gemset.nix b/pkgs/by-name/tr/tree-from-tags/gemset.nix
index 4bfa217b1776..67fd0af05823 100644
--- a/pkgs/by-name/tr/tree-from-tags/gemset.nix
+++ b/pkgs/by-name/tr/tree-from-tags/gemset.nix
@@ -2,7 +2,7 @@
   taglib-ruby = {
     source = {
       remotes = [ "https://rubygems.org" ];
-      hash = "sha256-sZ+h9OOEHTz8e9uEXpPN4NjA8gNWAgDaIMIwZts/D2U=";
+      sha256 = "0r8g7zdncc6243d000jn0grc1n70rn9mx16vggy3q7c4wgsa37xi";
       type = "gem";
     };
     version = "0.7.1";
diff --git a/pkgs/by-name/tr/tree-from-tags/package.nix b/pkgs/by-name/tr/tree-from-tags/package.nix
index 0a8b810d7bf5..eb571a41ddf4 100644
--- a/pkgs/by-name/tr/tree-from-tags/package.nix
+++ b/pkgs/by-name/tr/tree-from-tags/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation {
   meta = {
     description = "Create file hierarchies from media tags";
     homepage = "https://www.emacswiki.org/emacs/Bongo";
-    platforms = lib.ruby.meta.platforms;
+    platforms = ruby.meta.platforms;
     maintainers = with lib.maintainers; [
       livnev
       dbrock
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b8fb941dff00..a849f0be5534 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19349,4 +19349,8 @@ with pkgs;
   cantata = callPackage ../by-name/ca/cantata/package.nix {
     ffmpeg = ffmpeg_6;
   };
+
+  tree-from-tags = callPackage ../by-name/tr/tree-from-tags/package.nix {
+    ruby = ruby_3_1;
+  };
 }
