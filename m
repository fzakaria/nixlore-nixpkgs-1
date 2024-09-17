From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] overcommit: migrate to pkgs/by-name, format with nixfmt-rfc-style
Date: Tue, 17 Sep 2024 18:50:20 +0000
Message-ID: <342605.patch.8b44cec89227@nixpkgs.nixlore.dev>
In-Reply-To: <342605@nixpkgs.nixlore.dev>
References: <342605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342605/commits/8b44cec89227e1673fbf86c29210e385d2864d7e
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/overcommit/Gemfile            |  2 +
 pkgs/by-name/ov/overcommit/Gemfile.lock       | 19 ++++++++
 pkgs/by-name/ov/overcommit/gemset.nix         | 43 +++++++++++++++++++
 pkgs/by-name/ov/overcommit/package.nix        | 26 +++++++++++
 pkgs/development/tools/overcommit/Gemfile     |  2 -
 .../development/tools/overcommit/Gemfile.lock | 19 --------
 pkgs/development/tools/overcommit/default.nix | 19 --------
 pkgs/development/tools/overcommit/gemset.nix  | 43 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 9 files changed, 90 insertions(+), 85 deletions(-)
 create mode 100644 pkgs/by-name/ov/overcommit/Gemfile
 create mode 100644 pkgs/by-name/ov/overcommit/Gemfile.lock
 create mode 100644 pkgs/by-name/ov/overcommit/gemset.nix
 create mode 100644 pkgs/by-name/ov/overcommit/package.nix
 delete mode 100644 pkgs/development/tools/overcommit/Gemfile
 delete mode 100644 pkgs/development/tools/overcommit/Gemfile.lock
 delete mode 100644 pkgs/development/tools/overcommit/default.nix
 delete mode 100644 pkgs/development/tools/overcommit/gemset.nix

diff --git a/pkgs/by-name/ov/overcommit/Gemfile b/pkgs/by-name/ov/overcommit/Gemfile
new file mode 100644
index 000000000000..39325c7561b3
--- /dev/null
+++ b/pkgs/by-name/ov/overcommit/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'overcommit'
diff --git a/pkgs/by-name/ov/overcommit/Gemfile.lock b/pkgs/by-name/ov/overcommit/Gemfile.lock
new file mode 100644
index 000000000000..1c75368b7d81
--- /dev/null
+++ b/pkgs/by-name/ov/overcommit/Gemfile.lock
@@ -0,0 +1,19 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    childprocess (4.1.0)
+    iniparse (1.5.0)
+    overcommit (0.60.0)
+      childprocess (>= 0.6.3, < 5)
+      iniparse (~> 1.4)
+      rexml (~> 3.2)
+    rexml (3.2.6)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  overcommit
+
+BUNDLED WITH
+   2.4.17
diff --git a/pkgs/by-name/ov/overcommit/gemset.nix b/pkgs/by-name/ov/overcommit/gemset.nix
new file mode 100644
index 000000000000..96e84f288e4f
--- /dev/null
+++ b/pkgs/by-name/ov/overcommit/gemset.nix
@@ -0,0 +1,43 @@
+{
+  childprocess = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1lvcp8bsd35g57f7wz4jigcw2sryzzwrpcgjwwf3chmjrjcww5in";
+      type = "gem";
+    };
+    version = "4.1.0";
+  };
+  iniparse = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1wb1qy4i2xrrd92dc34pi7q7ibrjpapzk9y465v0n9caiplnb89n";
+      type = "gem";
+    };
+    version = "1.5.0";
+  };
+  overcommit = {
+    dependencies = ["childprocess" "iniparse" "rexml"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0slqmsycbqx746liwq0qw0c81xrp4051iff8s574a4fmj941gkia";
+      type = "gem";
+    };
+    version = "0.60.0";
+  };
+  rexml = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "05i8518ay14kjbma550mv0jm8a6di8yp5phzrd8rj44z9qnrlrp0";
+      type = "gem";
+    };
+    version = "3.2.6";
+  };
+}
diff --git a/pkgs/by-name/ov/overcommit/package.nix b/pkgs/by-name/ov/overcommit/package.nix
new file mode 100644
index 000000000000..4cf5049acd69
--- /dev/null
+++ b/pkgs/by-name/ov/overcommit/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  bundlerApp,
+  bundlerUpdateScript,
+}:
+
+bundlerApp {
+  pname = "overcommit";
+  gemdir = ./.;
+  exes = [ "overcommit" ];
+
+  passthru = {
+    updateScript = bundlerUpdateScript "overcommit";
+  };
+
+  meta = with lib; {
+    description = "Tool to manage and configure Git hooks";
+    homepage = "https://github.com/sds/overcommit";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      Br1ght0ne
+      anthonyroussel
+    ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/tools/overcommit/Gemfile b/pkgs/development/tools/overcommit/Gemfile
deleted file mode 100644
index 39325c7561b3..000000000000
--- a/pkgs/development/tools/overcommit/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source 'https://rubygems.org'
-gem 'overcommit'
diff --git a/pkgs/development/tools/overcommit/Gemfile.lock b/pkgs/development/tools/overcommit/Gemfile.lock
deleted file mode 100644
index 1c75368b7d81..000000000000
--- a/pkgs/development/tools/overcommit/Gemfile.lock
+++ /dev/null
@@ -1,19 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    childprocess (4.1.0)
-    iniparse (1.5.0)
-    overcommit (0.60.0)
-      childprocess (>= 0.6.3, < 5)
-      iniparse (~> 1.4)
-      rexml (~> 3.2)
-    rexml (3.2.6)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  overcommit
-
-BUNDLED WITH
-   2.4.17
diff --git a/pkgs/development/tools/overcommit/default.nix b/pkgs/development/tools/overcommit/default.nix
deleted file mode 100644
index 663a13af370d..000000000000
--- a/pkgs/development/tools/overcommit/default.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{ lib, bundlerApp, bundlerUpdateScript }:
-
-bundlerApp {
-  pname = "overcommit";
-  gemdir = ./.;
-  exes = [ "overcommit" ];
-
-  passthru = {
-    updateScript = bundlerUpdateScript "overcommit";
-  };
-
-  meta = with lib; {
-    description = "Tool to manage and configure Git hooks";
-    homepage    = "https://github.com/sds/overcommit";
-    license     = licenses.mit;
-    maintainers = with maintainers; [ Br1ght0ne anthonyroussel ];
-    platforms   = platforms.unix;
-  };
-}
diff --git a/pkgs/development/tools/overcommit/gemset.nix b/pkgs/development/tools/overcommit/gemset.nix
deleted file mode 100644
index 96e84f288e4f..000000000000
--- a/pkgs/development/tools/overcommit/gemset.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  childprocess = {
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1lvcp8bsd35g57f7wz4jigcw2sryzzwrpcgjwwf3chmjrjcww5in";
-      type = "gem";
-    };
-    version = "4.1.0";
-  };
-  iniparse = {
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1wb1qy4i2xrrd92dc34pi7q7ibrjpapzk9y465v0n9caiplnb89n";
-      type = "gem";
-    };
-    version = "1.5.0";
-  };
-  overcommit = {
-    dependencies = ["childprocess" "iniparse" "rexml"];
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0slqmsycbqx746liwq0qw0c81xrp4051iff8s574a4fmj941gkia";
-      type = "gem";
-    };
-    version = "0.60.0";
-  };
-  rexml = {
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "05i8518ay14kjbma550mv0jm8a6di8yp5phzrd8rj44z9qnrlrp0";
-      type = "gem";
-    };
-    version = "3.2.6";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9f5a5ece5be8..bacb9d517a3f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11008,8 +11008,6 @@ with pkgs;
 
   ovftool = callPackage ../tools/virtualization/ovftool { };
 
-  overcommit = callPackage ../development/tools/overcommit { };
-
   overmind = callPackage ../applications/misc/overmind { };
 
   oxker = callPackage ../applications/misc/oxker { };
