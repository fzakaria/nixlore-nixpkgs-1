From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] tree-from-tags: move to by-name
Date: Wed, 06 Nov 2024 13:00:34 +0000
Message-ID: <354014.patch.cf0033968af6@nixpkgs.nixlore.dev>
In-Reply-To: <354014@nixpkgs.nixlore.dev>
References: <354014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354014/commits/cf0033968af69cee994162a2798097ea8c0ba506
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/audio/tree-from-tags/Gemfile |  3 --
 .../audio/tree-from-tags/Gemfile.lock         | 13 -------
 .../audio/tree-from-tags/default.nix          | 39 -------------------
 .../audio/tree-from-tags/gemset.nix           | 10 -----
 pkgs/by-name/tr/tree-from-tags/Gemfile        |  3 ++
 pkgs/by-name/tr/tree-from-tags/Gemfile.lock   | 13 +++++++
 pkgs/by-name/tr/tree-from-tags/gemset.nix     | 10 +++++
 pkgs/by-name/tr/tree-from-tags/package.nix    | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 9 files changed, 65 insertions(+), 67 deletions(-)
 delete mode 100644 pkgs/applications/audio/tree-from-tags/Gemfile
 delete mode 100644 pkgs/applications/audio/tree-from-tags/Gemfile.lock
 delete mode 100644 pkgs/applications/audio/tree-from-tags/default.nix
 delete mode 100644 pkgs/applications/audio/tree-from-tags/gemset.nix
 create mode 100644 pkgs/by-name/tr/tree-from-tags/Gemfile
 create mode 100644 pkgs/by-name/tr/tree-from-tags/Gemfile.lock
 create mode 100644 pkgs/by-name/tr/tree-from-tags/gemset.nix
 create mode 100644 pkgs/by-name/tr/tree-from-tags/package.nix

diff --git a/pkgs/applications/audio/tree-from-tags/Gemfile b/pkgs/applications/audio/tree-from-tags/Gemfile
deleted file mode 100644
index 24f308f3f423..000000000000
--- a/pkgs/applications/audio/tree-from-tags/Gemfile
+++ /dev/null
@@ -1,3 +0,0 @@
-source "https://rubygems.org"
-
-gem "taglib-ruby"
diff --git a/pkgs/applications/audio/tree-from-tags/Gemfile.lock b/pkgs/applications/audio/tree-from-tags/Gemfile.lock
deleted file mode 100644
index 0ae90c1aebbe..000000000000
--- a/pkgs/applications/audio/tree-from-tags/Gemfile.lock
+++ /dev/null
@@ -1,13 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    taglib-ruby (0.7.1)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  taglib-ruby
-
-BUNDLED WITH
-   2.1.4
diff --git a/pkgs/applications/audio/tree-from-tags/default.nix b/pkgs/applications/audio/tree-from-tags/default.nix
deleted file mode 100644
index 9b81cc250c1b..000000000000
--- a/pkgs/applications/audio/tree-from-tags/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib, stdenv, bundlerEnv, ruby, fetchFromGitHub }:
-let
-  version = "1.1";
-  gems = bundlerEnv {
-    name = "tree-from-tags-${version}-gems";
-    inherit ruby;
-    gemdir  = ./.;
-  };
-in stdenv.mkDerivation {
-  pname = "tree-from-tags";
-  inherit version;
-  src = fetchFromGitHub {
-    owner  = "dbrock";
-    repo   = "bongo";
-    rev    = version;
-    sha256 = "1nszph9mn98flyhn1jq3y6mdh6jymjkvj5ng36ql016dj92apvhv";
-  };
-  buildInputs = [ gems ruby ];
-  installPhase = ''
-    mkdir -p $out/{bin,share}
-    cp tree-from-tags.rb $out/share/
-    bin=$out/bin/tree-from-tags
-# we are using bundle exec to start in the bundled environment
-    cat > $bin <<EOF
-#!/bin/sh -e
-exec ${gems}/bin/bundle exec ${ruby}/bin/ruby "$out"/share/tree-from-tags.rb "\$@"
-EOF
-    chmod +x $bin
-  '';
-
-  meta = with lib; {
-    description = "Create file hierarchies from media tags";
-    homepage = "https://www.emacswiki.org/emacs/Bongo";
-    platforms = ruby.meta.platforms;
-    maintainers = [ maintainers.livnev maintainers.dbrock ];
-    license = licenses.gpl2Plus;
-    mainProgram = "tree-from-tags";
-  };
-}
diff --git a/pkgs/applications/audio/tree-from-tags/gemset.nix b/pkgs/applications/audio/tree-from-tags/gemset.nix
deleted file mode 100644
index f482d174ebc2..000000000000
--- a/pkgs/applications/audio/tree-from-tags/gemset.nix
+++ /dev/null
@@ -1,10 +0,0 @@
-{
-  taglib-ruby = {
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0r8g7zdncc6243d000jn0grc1n70rn9mx16vggy3q7c4wgsa37xi";
-      type = "gem";
-    };
-    version = "0.7.1";
-  };
-}
diff --git a/pkgs/by-name/tr/tree-from-tags/Gemfile b/pkgs/by-name/tr/tree-from-tags/Gemfile
new file mode 100644
index 000000000000..24f308f3f423
--- /dev/null
+++ b/pkgs/by-name/tr/tree-from-tags/Gemfile
@@ -0,0 +1,3 @@
+source "https://rubygems.org"
+
+gem "taglib-ruby"
diff --git a/pkgs/by-name/tr/tree-from-tags/Gemfile.lock b/pkgs/by-name/tr/tree-from-tags/Gemfile.lock
new file mode 100644
index 000000000000..0ae90c1aebbe
--- /dev/null
+++ b/pkgs/by-name/tr/tree-from-tags/Gemfile.lock
@@ -0,0 +1,13 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    taglib-ruby (0.7.1)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  taglib-ruby
+
+BUNDLED WITH
+   2.1.4
diff --git a/pkgs/by-name/tr/tree-from-tags/gemset.nix b/pkgs/by-name/tr/tree-from-tags/gemset.nix
new file mode 100644
index 000000000000..f482d174ebc2
--- /dev/null
+++ b/pkgs/by-name/tr/tree-from-tags/gemset.nix
@@ -0,0 +1,10 @@
+{
+  taglib-ruby = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0r8g7zdncc6243d000jn0grc1n70rn9mx16vggy3q7c4wgsa37xi";
+      type = "gem";
+    };
+    version = "0.7.1";
+  };
+}
diff --git a/pkgs/by-name/tr/tree-from-tags/package.nix b/pkgs/by-name/tr/tree-from-tags/package.nix
new file mode 100644
index 000000000000..9b81cc250c1b
--- /dev/null
+++ b/pkgs/by-name/tr/tree-from-tags/package.nix
@@ -0,0 +1,39 @@
+{ lib, stdenv, bundlerEnv, ruby, fetchFromGitHub }:
+let
+  version = "1.1";
+  gems = bundlerEnv {
+    name = "tree-from-tags-${version}-gems";
+    inherit ruby;
+    gemdir  = ./.;
+  };
+in stdenv.mkDerivation {
+  pname = "tree-from-tags";
+  inherit version;
+  src = fetchFromGitHub {
+    owner  = "dbrock";
+    repo   = "bongo";
+    rev    = version;
+    sha256 = "1nszph9mn98flyhn1jq3y6mdh6jymjkvj5ng36ql016dj92apvhv";
+  };
+  buildInputs = [ gems ruby ];
+  installPhase = ''
+    mkdir -p $out/{bin,share}
+    cp tree-from-tags.rb $out/share/
+    bin=$out/bin/tree-from-tags
+# we are using bundle exec to start in the bundled environment
+    cat > $bin <<EOF
+#!/bin/sh -e
+exec ${gems}/bin/bundle exec ${ruby}/bin/ruby "$out"/share/tree-from-tags.rb "\$@"
+EOF
+    chmod +x $bin
+  '';
+
+  meta = with lib; {
+    description = "Create file hierarchies from media tags";
+    homepage = "https://www.emacswiki.org/emacs/Bongo";
+    platforms = ruby.meta.platforms;
+    maintainers = [ maintainers.livnev maintainers.dbrock ];
+    license = licenses.gpl2Plus;
+    mainProgram = "tree-from-tags";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b3226511390c..b8fb941dff00 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16211,8 +16211,6 @@ with pkgs;
     wlroots = wlroots_0_18;
   };
 
-  tree-from-tags = callPackage ../applications/audio/tree-from-tags { };
-
   treesheets = callPackage ../applications/office/treesheets {
     wxGTK = wxGTK32;
     inherit (darwin.apple_sdk.frameworks) Cocoa;
