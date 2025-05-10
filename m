From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vimgolf: migrate to by-name
Date: Sat, 10 May 2025 01:46:05 +0000
Message-ID: <405754.patch.72542147a19e@nixpkgs.nixlore.dev>
In-Reply-To: <405754@nixpkgs.nixlore.dev>
References: <405754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405754/commits/72542147a19e3a6387eb9c9b12f24a0bf8cdb66c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vimgolf/Gemfile      |  2 ++
 pkgs/by-name/vi/vimgolf/Gemfile.lock | 19 +++++++++++
 pkgs/by-name/vi/vimgolf/gemset.nix   | 47 ++++++++++++++++++++++++++++
 pkgs/by-name/vi/vimgolf/package.nix  | 21 +++++++++++++
 pkgs/games/vimgolf/Gemfile           |  2 --
 pkgs/games/vimgolf/Gemfile.lock      | 19 -----------
 pkgs/games/vimgolf/default.nix       | 21 -------------
 pkgs/games/vimgolf/gemset.nix        | 47 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 --
 9 files changed, 89 insertions(+), 91 deletions(-)
 create mode 100644 pkgs/by-name/vi/vimgolf/Gemfile
 create mode 100644 pkgs/by-name/vi/vimgolf/Gemfile.lock
 create mode 100644 pkgs/by-name/vi/vimgolf/gemset.nix
 create mode 100644 pkgs/by-name/vi/vimgolf/package.nix
 delete mode 100644 pkgs/games/vimgolf/Gemfile
 delete mode 100644 pkgs/games/vimgolf/Gemfile.lock
 delete mode 100644 pkgs/games/vimgolf/default.nix
 delete mode 100644 pkgs/games/vimgolf/gemset.nix

diff --git a/pkgs/by-name/vi/vimgolf/Gemfile b/pkgs/by-name/vi/vimgolf/Gemfile
new file mode 100644
index 000000000000..a375239ffc82
--- /dev/null
+++ b/pkgs/by-name/vi/vimgolf/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'vimgolf'
diff --git a/pkgs/by-name/vi/vimgolf/Gemfile.lock b/pkgs/by-name/vi/vimgolf/Gemfile.lock
new file mode 100644
index 000000000000..9eaf1172d05e
--- /dev/null
+++ b/pkgs/by-name/vi/vimgolf/Gemfile.lock
@@ -0,0 +1,19 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    highline (2.0.3)
+    json_pure (2.6.1)
+    thor (1.2.1)
+    vimgolf (0.5.0)
+      highline (~> 2.0, >= 2.0.3)
+      json_pure (~> 2.3, >= 2.3.1)
+      thor (~> 1.0, >= 1.0.1)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  vimgolf
+
+BUNDLED WITH
+   2.1.4
diff --git a/pkgs/by-name/vi/vimgolf/gemset.nix b/pkgs/by-name/vi/vimgolf/gemset.nix
new file mode 100644
index 000000000000..f2c7c7c0d735
--- /dev/null
+++ b/pkgs/by-name/vi/vimgolf/gemset.nix
@@ -0,0 +1,47 @@
+{
+  highline = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0yclf57n2j3cw8144ania99h1zinf8q3f5zrhqa754j6gl95rp9d";
+      type = "gem";
+    };
+    version = "2.0.3";
+  };
+  json_pure = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "05ddn30jkpw6anfakfm7lffnrl2i0265ryrrwa4j0ivihjr95y82";
+      type = "gem";
+    };
+    version = "2.6.1";
+  };
+  thor = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0inl77jh4ia03jw3iqm5ipr76ghal3hyjrd6r8zqsswwvi9j2xdi";
+      type = "gem";
+    };
+    version = "1.2.1";
+  };
+  vimgolf = {
+    dependencies = [
+      "highline"
+      "json_pure"
+      "thor"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "190dzqkvshd4i6jf30xnpm4sczraw6rdh4wvfh6qnmg0czmj0sny";
+      type = "gem";
+    };
+    version = "0.5.0";
+  };
+}
diff --git a/pkgs/by-name/vi/vimgolf/package.nix b/pkgs/by-name/vi/vimgolf/package.nix
new file mode 100644
index 000000000000..f2e6c5075f14
--- /dev/null
+++ b/pkgs/by-name/vi/vimgolf/package.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  bundlerApp,
+  bundlerUpdateScript,
+}:
+
+bundlerApp {
+  pname = "vimgolf";
+  gemdir = ./.;
+  exes = [ "vimgolf" ];
+
+  passthru.updateScript = bundlerUpdateScript "vimgolf";
+
+  meta = with lib; {
+    description = "Game that tests Vim efficiency";
+    homepage = "https://vimgolf.com";
+    license = licenses.mit;
+    maintainers = with maintainers; [ leungbk ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/games/vimgolf/Gemfile b/pkgs/games/vimgolf/Gemfile
deleted file mode 100644
index a375239ffc82..000000000000
--- a/pkgs/games/vimgolf/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source 'https://rubygems.org'
-gem 'vimgolf'
diff --git a/pkgs/games/vimgolf/Gemfile.lock b/pkgs/games/vimgolf/Gemfile.lock
deleted file mode 100644
index 9eaf1172d05e..000000000000
--- a/pkgs/games/vimgolf/Gemfile.lock
+++ /dev/null
@@ -1,19 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    highline (2.0.3)
-    json_pure (2.6.1)
-    thor (1.2.1)
-    vimgolf (0.5.0)
-      highline (~> 2.0, >= 2.0.3)
-      json_pure (~> 2.3, >= 2.3.1)
-      thor (~> 1.0, >= 1.0.1)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  vimgolf
-
-BUNDLED WITH
-   2.1.4
diff --git a/pkgs/games/vimgolf/default.nix b/pkgs/games/vimgolf/default.nix
deleted file mode 100644
index f2e6c5075f14..000000000000
--- a/pkgs/games/vimgolf/default.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{
-  lib,
-  bundlerApp,
-  bundlerUpdateScript,
-}:
-
-bundlerApp {
-  pname = "vimgolf";
-  gemdir = ./.;
-  exes = [ "vimgolf" ];
-
-  passthru.updateScript = bundlerUpdateScript "vimgolf";
-
-  meta = with lib; {
-    description = "Game that tests Vim efficiency";
-    homepage = "https://vimgolf.com";
-    license = licenses.mit;
-    maintainers = with maintainers; [ leungbk ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/games/vimgolf/gemset.nix b/pkgs/games/vimgolf/gemset.nix
deleted file mode 100644
index f2c7c7c0d735..000000000000
--- a/pkgs/games/vimgolf/gemset.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  highline = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0yclf57n2j3cw8144ania99h1zinf8q3f5zrhqa754j6gl95rp9d";
-      type = "gem";
-    };
-    version = "2.0.3";
-  };
-  json_pure = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "05ddn30jkpw6anfakfm7lffnrl2i0265ryrrwa4j0ivihjr95y82";
-      type = "gem";
-    };
-    version = "2.6.1";
-  };
-  thor = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0inl77jh4ia03jw3iqm5ipr76ghal3hyjrd6r8zqsswwvi9j2xdi";
-      type = "gem";
-    };
-    version = "1.2.1";
-  };
-  vimgolf = {
-    dependencies = [
-      "highline"
-      "json_pure"
-      "thor"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "190dzqkvshd4i6jf30xnpm4sczraw6rdh4wvfh6qnmg0czmj0sny";
-      type = "gem";
-    };
-    version = "0.5.0";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 43ecd33124f6..a8619d14ab05 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14387,8 +14387,6 @@ with pkgs;
 
   qpdfview = libsForQt5.callPackage ../applications/office/qpdfview { };
 
-  vimgolf = callPackage ../games/vimgolf { };
-
   # this is a lower-level alternative to wrapNeovim conceived to handle
   # more usecases when wrapping neovim. The interface is being actively worked on
   # so expect breakage. use wrapNeovim instead if you want a stable alternative
