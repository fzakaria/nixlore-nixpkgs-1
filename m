From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rufo: Migrate to by-name
Date: Tue, 25 Mar 2025 17:41:16 +0000
Message-ID: <393144.patch.60bbc906083f@nixpkgs.nixlore.dev>
In-Reply-To: <393144@nixpkgs.nixlore.dev>
References: <393144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393144/commits/60bbc906083f3c47def573d9ef9de8eee54201dc
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rufo/Gemfile             |  3 +++
 pkgs/by-name/ru/rufo/Gemfile.lock        | 13 +++++++++++++
 pkgs/by-name/ru/rufo/gemset.nix          | 12 ++++++++++++
 pkgs/by-name/ru/rufo/package.nix         | 21 +++++++++++++++++++++
 pkgs/development/tools/rufo/Gemfile      |  3 ---
 pkgs/development/tools/rufo/Gemfile.lock | 13 -------------
 pkgs/development/tools/rufo/default.nix  | 21 ---------------------
 pkgs/development/tools/rufo/gemset.nix   | 12 ------------
 pkgs/top-level/all-packages.nix          |  2 --
 9 files changed, 49 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/by-name/ru/rufo/Gemfile
 create mode 100644 pkgs/by-name/ru/rufo/Gemfile.lock
 create mode 100644 pkgs/by-name/ru/rufo/gemset.nix
 create mode 100644 pkgs/by-name/ru/rufo/package.nix
 delete mode 100644 pkgs/development/tools/rufo/Gemfile
 delete mode 100644 pkgs/development/tools/rufo/Gemfile.lock
 delete mode 100644 pkgs/development/tools/rufo/default.nix
 delete mode 100644 pkgs/development/tools/rufo/gemset.nix

diff --git a/pkgs/by-name/ru/rufo/Gemfile b/pkgs/by-name/ru/rufo/Gemfile
new file mode 100644
index 000000000000..5db4a68b13ca
--- /dev/null
+++ b/pkgs/by-name/ru/rufo/Gemfile
@@ -0,0 +1,3 @@
+source 'https://rubygems.org'
+
+gem 'rufo'
diff --git a/pkgs/by-name/ru/rufo/Gemfile.lock b/pkgs/by-name/ru/rufo/Gemfile.lock
new file mode 100644
index 000000000000..cac8a74d828c
--- /dev/null
+++ b/pkgs/by-name/ru/rufo/Gemfile.lock
@@ -0,0 +1,13 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    rufo (0.18.1)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  rufo
+
+BUNDLED WITH
+   2.6.2
diff --git a/pkgs/by-name/ru/rufo/gemset.nix b/pkgs/by-name/ru/rufo/gemset.nix
new file mode 100644
index 000000000000..ec79e581f6c7
--- /dev/null
+++ b/pkgs/by-name/ru/rufo/gemset.nix
@@ -0,0 +1,12 @@
+{
+  rufo = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0jcdkl9kpk96kby9qw46klgdy0nxswsbicxdq0dbdhhg7v00cc3r";
+      type = "gem";
+    };
+    version = "0.18.1";
+  };
+}
diff --git a/pkgs/by-name/ru/rufo/package.nix b/pkgs/by-name/ru/rufo/package.nix
new file mode 100644
index 000000000000..ebd32f78be7b
--- /dev/null
+++ b/pkgs/by-name/ru/rufo/package.nix
@@ -0,0 +1,21 @@
+{
+  bundlerApp,
+  bundlerUpdateScript,
+  lib,
+}:
+
+bundlerApp {
+  pname = "rufo";
+  gemdir = ./.;
+  exes = [ "rufo" ];
+
+  passthru.updateScript = bundlerUpdateScript "rufo";
+
+  meta = with lib; {
+    description = "Ruby formatter";
+    homepage = "https://github.com/ruby-formatter/rufo";
+    license = licenses.mit;
+    maintainers = with maintainers; [ andersk ];
+    mainProgram = "rufo";
+  };
+}
diff --git a/pkgs/development/tools/rufo/Gemfile b/pkgs/development/tools/rufo/Gemfile
deleted file mode 100644
index 5db4a68b13ca..000000000000
--- a/pkgs/development/tools/rufo/Gemfile
+++ /dev/null
@@ -1,3 +0,0 @@
-source 'https://rubygems.org'
-
-gem 'rufo'
diff --git a/pkgs/development/tools/rufo/Gemfile.lock b/pkgs/development/tools/rufo/Gemfile.lock
deleted file mode 100644
index cac8a74d828c..000000000000
--- a/pkgs/development/tools/rufo/Gemfile.lock
+++ /dev/null
@@ -1,13 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    rufo (0.18.1)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  rufo
-
-BUNDLED WITH
-   2.6.2
diff --git a/pkgs/development/tools/rufo/default.nix b/pkgs/development/tools/rufo/default.nix
deleted file mode 100644
index ebd32f78be7b..000000000000
--- a/pkgs/development/tools/rufo/default.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{
-  bundlerApp,
-  bundlerUpdateScript,
-  lib,
-}:
-
-bundlerApp {
-  pname = "rufo";
-  gemdir = ./.;
-  exes = [ "rufo" ];
-
-  passthru.updateScript = bundlerUpdateScript "rufo";
-
-  meta = with lib; {
-    description = "Ruby formatter";
-    homepage = "https://github.com/ruby-formatter/rufo";
-    license = licenses.mit;
-    maintainers = with maintainers; [ andersk ];
-    mainProgram = "rufo";
-  };
-}
diff --git a/pkgs/development/tools/rufo/gemset.nix b/pkgs/development/tools/rufo/gemset.nix
deleted file mode 100644
index ec79e581f6c7..000000000000
--- a/pkgs/development/tools/rufo/gemset.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{
-  rufo = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0jcdkl9kpk96kby9qw46klgdy0nxswsbicxdq0dbdhhg7v00cc3r";
-      type = "gem";
-    };
-    version = "0.18.1";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e40fe12a25a6..b4402029d4d5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7968,8 +7968,6 @@ with pkgs;
 
   rr = callPackage ../development/tools/analysis/rr { };
 
-  rufo = callPackage ../development/tools/rufo { };
-
   muonStandalone = muon.override {
     embedSamurai = true;
     buildDocs = false;
