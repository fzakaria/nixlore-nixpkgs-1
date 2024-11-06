From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tree-from-tags: improvement
Date: Wed, 06 Nov 2024 13:00:36 +0000
Message-ID: <354014.patch.2f037ff56f15@nixpkgs.nixlore.dev>
In-Reply-To: <354014@nixpkgs.nixlore.dev>
References: <354014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354014/commits/2f037ff56f15393f7104931b2cb7e20db750e21e
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-from-tags/gemset.nix  |  2 +-
 pkgs/by-name/tr/tree-from-tags/package.nix | 27 ++++++++++++----------
 2 files changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/tr/tree-from-tags/gemset.nix b/pkgs/by-name/tr/tree-from-tags/gemset.nix
index 67fd0af05823..4bfa217b1776 100644
--- a/pkgs/by-name/tr/tree-from-tags/gemset.nix
+++ b/pkgs/by-name/tr/tree-from-tags/gemset.nix
@@ -2,7 +2,7 @@
   taglib-ruby = {
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0r8g7zdncc6243d000jn0grc1n70rn9mx16vggy3q7c4wgsa37xi";
+      hash = "sha256-sZ+h9OOEHTz8e9uEXpPN4NjA8gNWAgDaIMIwZts/D2U=";
       type = "gem";
     };
     version = "0.7.1";
diff --git a/pkgs/by-name/tr/tree-from-tags/package.nix b/pkgs/by-name/tr/tree-from-tags/package.nix
index 05d8af544857..0a8b810d7bf5 100644
--- a/pkgs/by-name/tr/tree-from-tags/package.nix
+++ b/pkgs/by-name/tr/tree-from-tags/package.nix
@@ -16,37 +16,40 @@ in
 stdenv.mkDerivation {
   pname = "tree-from-tags";
   inherit version;
+
   src = fetchFromGitHub {
     owner = "dbrock";
     repo = "bongo";
     rev = version;
-    sha256 = "1nszph9mn98flyhn1jq3y6mdh6jymjkvj5ng36ql016dj92apvhv";
+    hash = "sha256-G+6rRJLNBECxGc8WuaesXhrYqvEDy2Chpw4lWxO8X9s=";
   };
+
   buildInputs = [
     gems
     ruby
   ];
+
   installPhase = ''
-        mkdir -p $out/{bin,share}
-        cp tree-from-tags.rb $out/share/
-        bin=$out/bin/tree-from-tags
+    mkdir -p $out/{bin,share}
+    cp tree-from-tags.rb $out/share/
+    bin=$out/bin/tree-from-tags
     # we are using bundle exec to start in the bundled environment
-        cat > $bin <<EOF
+    cat > $bin <<EOF
     #!/bin/sh -e
     exec ${gems}/bin/bundle exec ${ruby}/bin/ruby "$out"/share/tree-from-tags.rb "\$@"
     EOF
-        chmod +x $bin
+    chmod +x $bin
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Create file hierarchies from media tags";
     homepage = "https://www.emacswiki.org/emacs/Bongo";
-    platforms = ruby.meta.platforms;
-    maintainers = [
-      maintainers.livnev
-      maintainers.dbrock
+    platforms = lib.ruby.meta.platforms;
+    maintainers = with lib.maintainers; [
+      livnev
+      dbrock
     ];
-    license = licenses.gpl2Plus;
+    license = lib.licenses.gpl2Plus;
     mainProgram = "tree-from-tags";
   };
 }
