From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] timetrap: Migrate to by-name
Date: Sun, 11 May 2025 14:25:50 +0000
Message-ID: <406189.patch.4eefc796b003@nixpkgs.nixlore.dev>
In-Reply-To: <406189@nixpkgs.nixlore.dev>
References: <406189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406189/commits/4eefc796b003d92abbd3ede14a5acdf2f0419ea7
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/timetrap/Gemfile     |  2 -
 .../applications/office/timetrap/Gemfile.lock | 23 -------
 pkgs/applications/office/timetrap/default.nix | 66 ------------------
 pkgs/applications/office/timetrap/gemset.nix  | 69 -------------------
 pkgs/by-name/ti/timetrap/Gemfile              |  2 +
 pkgs/by-name/ti/timetrap/Gemfile.lock         | 23 +++++++
 pkgs/by-name/ti/timetrap/gemset.nix           | 69 +++++++++++++++++++
 pkgs/by-name/ti/timetrap/package.nix          | 66 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 9 files changed, 160 insertions(+), 162 deletions(-)
 delete mode 100644 pkgs/applications/office/timetrap/Gemfile
 delete mode 100644 pkgs/applications/office/timetrap/Gemfile.lock
 delete mode 100644 pkgs/applications/office/timetrap/default.nix
 delete mode 100644 pkgs/applications/office/timetrap/gemset.nix
 create mode 100644 pkgs/by-name/ti/timetrap/Gemfile
 create mode 100644 pkgs/by-name/ti/timetrap/Gemfile.lock
 create mode 100644 pkgs/by-name/ti/timetrap/gemset.nix
 create mode 100644 pkgs/by-name/ti/timetrap/package.nix

diff --git a/pkgs/applications/office/timetrap/Gemfile b/pkgs/applications/office/timetrap/Gemfile
deleted file mode 100644
index 3ce845d11c10..000000000000
--- a/pkgs/applications/office/timetrap/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source 'https://rubygems.org'
-gem 'timetrap'
diff --git a/pkgs/applications/office/timetrap/Gemfile.lock b/pkgs/applications/office/timetrap/Gemfile.lock
deleted file mode 100644
index 15e399079253..000000000000
--- a/pkgs/applications/office/timetrap/Gemfile.lock
+++ /dev/null
@@ -1,23 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    bigdecimal (3.1.9)
-    chronic (0.10.2)
-    mini_portile2 (2.8.8)
-    sequel (5.90.0)
-      bigdecimal
-    sqlite3 (1.7.3)
-      mini_portile2 (~> 2.8.0)
-    timetrap (1.15.5)
-      chronic (~> 0.10.2)
-      sequel (~> 5.90.0)
-      sqlite3 (~> 1.4)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  timetrap
-
-BUNDLED WITH
-   2.6.6
diff --git a/pkgs/applications/office/timetrap/default.nix b/pkgs/applications/office/timetrap/default.nix
deleted file mode 100644
index 9e172d7e1866..000000000000
--- a/pkgs/applications/office/timetrap/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  stdenv,
-  lib,
-  bundlerEnv,
-  bundlerApp,
-  bundlerUpdateScript,
-  installShellFiles,
-}:
-
-let
-  ttBundlerApp = bundlerApp {
-    pname = "timetrap";
-    gemdir = ./.;
-    exes = [
-      "t"
-      "timetrap"
-    ];
-
-    passthru.updateScript = bundlerUpdateScript "timetrap";
-  };
-
-  ttGem = bundlerEnv {
-    pname = "timetrap";
-    gemdir = ./.;
-  };
-
-in
-
-stdenv.mkDerivation {
-  name = "timetrap";
-
-  dontUnpack = true;
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  installPhase = ''
-    mkdir $out
-    cd $out
-
-    mkdir bin; pushd bin
-    ln -vs ${ttBundlerApp}/bin/t
-    ln -vs ${ttBundlerApp}/bin/timetrap
-    popd
-
-    for c in t timetrap; do
-      installShellCompletion --cmd $c --bash ${ttGem}/lib/ruby/gems/*/gems/timetrap*/completions/bash/*
-      installShellCompletion --cmd $c --zsh ${ttGem}/lib/ruby/gems/*/gems/timetrap*/completions/zsh/*
-    done
-  '';
-
-  meta = with lib; {
-    description = "Simple command line time tracker written in ruby";
-    homepage = "https://github.com/samg/timetrap";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      jerith666
-      manveru
-      nicknovitski
-    ];
-    platforms = platforms.unix;
-  };
-
-  passthru = {
-    updateScript = ttBundlerApp.passthru.updateScript;
-  };
-}
diff --git a/pkgs/applications/office/timetrap/gemset.nix b/pkgs/applications/office/timetrap/gemset.nix
deleted file mode 100644
index 81c9b13ae61c..000000000000
--- a/pkgs/applications/office/timetrap/gemset.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  bigdecimal = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1k6qzammv9r6b2cw3siasaik18i6wjc5m0gw5nfdc6jj64h79z1g";
-      type = "gem";
-    };
-    version = "3.1.9";
-  };
-  chronic = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1hrdkn4g8x7dlzxwb1rfgr8kw3bp4ywg5l4y4i9c2g5cwv62yvvn";
-      type = "gem";
-    };
-    version = "0.10.2";
-  };
-  mini_portile2 = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0x8asxl83msn815lwmb2d7q5p29p7drhjv5va0byhk60v9n16iwf";
-      type = "gem";
-    };
-    version = "2.8.8";
-  };
-  sequel = {
-    dependencies = [ "bigdecimal" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1s5qhylirrmfbjhdjdfqaiksjlaqmgixl25sxd8znq8dqwqlrydz";
-      type = "gem";
-    };
-    version = "5.90.0";
-  };
-  sqlite3 = {
-    dependencies = [ "mini_portile2" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "073hd24qwx9j26cqbk0jma0kiajjv9fb8swv9rnz8j4mf0ygcxzs";
-      type = "gem";
-    };
-    version = "1.7.3";
-  };
-  timetrap = {
-    dependencies = [
-      "chronic"
-      "sequel"
-      "sqlite3"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0gcs9vyg1i3nsiiwrkqza14qj7h3chlg6w5icbf0ggjzswz3rwd2";
-      type = "gem";
-    };
-    version = "1.15.5";
-  };
-}
diff --git a/pkgs/by-name/ti/timetrap/Gemfile b/pkgs/by-name/ti/timetrap/Gemfile
new file mode 100644
index 000000000000..3ce845d11c10
--- /dev/null
+++ b/pkgs/by-name/ti/timetrap/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'timetrap'
diff --git a/pkgs/by-name/ti/timetrap/Gemfile.lock b/pkgs/by-name/ti/timetrap/Gemfile.lock
new file mode 100644
index 000000000000..15e399079253
--- /dev/null
+++ b/pkgs/by-name/ti/timetrap/Gemfile.lock
@@ -0,0 +1,23 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    bigdecimal (3.1.9)
+    chronic (0.10.2)
+    mini_portile2 (2.8.8)
+    sequel (5.90.0)
+      bigdecimal
+    sqlite3 (1.7.3)
+      mini_portile2 (~> 2.8.0)
+    timetrap (1.15.5)
+      chronic (~> 0.10.2)
+      sequel (~> 5.90.0)
+      sqlite3 (~> 1.4)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  timetrap
+
+BUNDLED WITH
+   2.6.6
diff --git a/pkgs/by-name/ti/timetrap/gemset.nix b/pkgs/by-name/ti/timetrap/gemset.nix
new file mode 100644
index 000000000000..81c9b13ae61c
--- /dev/null
+++ b/pkgs/by-name/ti/timetrap/gemset.nix
@@ -0,0 +1,69 @@
+{
+  bigdecimal = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1k6qzammv9r6b2cw3siasaik18i6wjc5m0gw5nfdc6jj64h79z1g";
+      type = "gem";
+    };
+    version = "3.1.9";
+  };
+  chronic = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1hrdkn4g8x7dlzxwb1rfgr8kw3bp4ywg5l4y4i9c2g5cwv62yvvn";
+      type = "gem";
+    };
+    version = "0.10.2";
+  };
+  mini_portile2 = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0x8asxl83msn815lwmb2d7q5p29p7drhjv5va0byhk60v9n16iwf";
+      type = "gem";
+    };
+    version = "2.8.8";
+  };
+  sequel = {
+    dependencies = [ "bigdecimal" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1s5qhylirrmfbjhdjdfqaiksjlaqmgixl25sxd8znq8dqwqlrydz";
+      type = "gem";
+    };
+    version = "5.90.0";
+  };
+  sqlite3 = {
+    dependencies = [ "mini_portile2" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "073hd24qwx9j26cqbk0jma0kiajjv9fb8swv9rnz8j4mf0ygcxzs";
+      type = "gem";
+    };
+    version = "1.7.3";
+  };
+  timetrap = {
+    dependencies = [
+      "chronic"
+      "sequel"
+      "sqlite3"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0gcs9vyg1i3nsiiwrkqza14qj7h3chlg6w5icbf0ggjzswz3rwd2";
+      type = "gem";
+    };
+    version = "1.15.5";
+  };
+}
diff --git a/pkgs/by-name/ti/timetrap/package.nix b/pkgs/by-name/ti/timetrap/package.nix
new file mode 100644
index 000000000000..9e172d7e1866
--- /dev/null
+++ b/pkgs/by-name/ti/timetrap/package.nix
@@ -0,0 +1,66 @@
+{
+  stdenv,
+  lib,
+  bundlerEnv,
+  bundlerApp,
+  bundlerUpdateScript,
+  installShellFiles,
+}:
+
+let
+  ttBundlerApp = bundlerApp {
+    pname = "timetrap";
+    gemdir = ./.;
+    exes = [
+      "t"
+      "timetrap"
+    ];
+
+    passthru.updateScript = bundlerUpdateScript "timetrap";
+  };
+
+  ttGem = bundlerEnv {
+    pname = "timetrap";
+    gemdir = ./.;
+  };
+
+in
+
+stdenv.mkDerivation {
+  name = "timetrap";
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  installPhase = ''
+    mkdir $out
+    cd $out
+
+    mkdir bin; pushd bin
+    ln -vs ${ttBundlerApp}/bin/t
+    ln -vs ${ttBundlerApp}/bin/timetrap
+    popd
+
+    for c in t timetrap; do
+      installShellCompletion --cmd $c --bash ${ttGem}/lib/ruby/gems/*/gems/timetrap*/completions/bash/*
+      installShellCompletion --cmd $c --zsh ${ttGem}/lib/ruby/gems/*/gems/timetrap*/completions/zsh/*
+    done
+  '';
+
+  meta = with lib; {
+    description = "Simple command line time tracker written in ruby";
+    homepage = "https://github.com/samg/timetrap";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      jerith666
+      manveru
+      nicknovitski
+    ];
+    platforms = platforms.unix;
+  };
+
+  passthru = {
+    updateScript = ttBundlerApp.passthru.updateScript;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb4bfd837e90..16a51f6cf728 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4590,8 +4590,6 @@ with pkgs;
 
   tiled = libsForQt5.callPackage ../applications/editors/tiled { };
 
-  timetrap = callPackage ../applications/office/timetrap { };
-
   tinc = callPackage ../tools/networking/tinc { };
 
   tikzit = libsForQt5.callPackage ../tools/typesetting/tikzit { };
