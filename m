From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/35] foreman: move to by-name
Date: Thu, 25 Jul 2024 20:39:46 +0000
Message-ID: <329997.patch.1629c2eac051@nixpkgs.nixlore.dev>
In-Reply-To: <329997@nixpkgs.nixlore.dev>
References: <329997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329997/commits/1629c2eac051952a09d87e5a0174dc83d1ed3382
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/foreman/Gemfile        |  3 +++
 pkgs/by-name/fo/foreman/Gemfile.lock   | 17 +++++++++++++++++
 pkgs/by-name/fo/foreman/gemset.nix     | 12 ++++++++++++
 pkgs/by-name/fo/foreman/package.nix    | 16 ++++++++++++++++
 pkgs/tools/system/foreman/Gemfile      |  3 ---
 pkgs/tools/system/foreman/Gemfile.lock | 17 -----------------
 pkgs/tools/system/foreman/default.nix  | 16 ----------------
 pkgs/tools/system/foreman/gemset.nix   | 12 ------------
 pkgs/top-level/all-packages.nix        |  2 --
 9 files changed, 48 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/fo/foreman/Gemfile
 create mode 100644 pkgs/by-name/fo/foreman/Gemfile.lock
 create mode 100644 pkgs/by-name/fo/foreman/gemset.nix
 create mode 100644 pkgs/by-name/fo/foreman/package.nix
 delete mode 100644 pkgs/tools/system/foreman/Gemfile
 delete mode 100644 pkgs/tools/system/foreman/Gemfile.lock
 delete mode 100644 pkgs/tools/system/foreman/default.nix
 delete mode 100644 pkgs/tools/system/foreman/gemset.nix

diff --git a/pkgs/by-name/fo/foreman/Gemfile b/pkgs/by-name/fo/foreman/Gemfile
new file mode 100644
index 000000000000..e25e6d790fc0
--- /dev/null
+++ b/pkgs/by-name/fo/foreman/Gemfile
@@ -0,0 +1,3 @@
+source "https://rubygems.org"
+
+gem "foreman"
diff --git a/pkgs/by-name/fo/foreman/Gemfile.lock b/pkgs/by-name/fo/foreman/Gemfile.lock
new file mode 100644
index 000000000000..dac60786a63f
--- /dev/null
+++ b/pkgs/by-name/fo/foreman/Gemfile.lock
@@ -0,0 +1,17 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    foreman (0.87.2)
+
+PLATFORMS
+  aarch64-darwin
+  aarch64-linux
+  ruby
+  x86_64-darwin
+  x86_64-linux
+
+DEPENDENCIES
+  foreman
+
+BUNDLED WITH
+   2.2.20
diff --git a/pkgs/by-name/fo/foreman/gemset.nix b/pkgs/by-name/fo/foreman/gemset.nix
new file mode 100644
index 000000000000..d5b053daf4c0
--- /dev/null
+++ b/pkgs/by-name/fo/foreman/gemset.nix
@@ -0,0 +1,12 @@
+{
+  foreman = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0szgxvnzwkzrfbq5dkwa98mig78aqglfy6irdsvq1gq045pbq9r7";
+      type = "gem";
+    };
+    version = "0.87.2";
+  };
+}
diff --git a/pkgs/by-name/fo/foreman/package.nix b/pkgs/by-name/fo/foreman/package.nix
new file mode 100644
index 000000000000..8a7cfde32ee0
--- /dev/null
+++ b/pkgs/by-name/fo/foreman/package.nix
@@ -0,0 +1,16 @@
+{ bundlerEnv, lib, ruby }:
+
+bundlerEnv {
+  inherit ruby;
+  pname = "foreman";
+  gemdir = ./.;
+
+  meta = with lib; {
+    description = "Process manager for applications with multiple components";
+    homepage = "https://github.com/ddollar/foreman";
+    license = licenses.mit;
+    maintainers = with maintainers; [ zimbatm ];
+    platforms = ruby.meta.platforms;
+    mainProgram = "foreman";
+  };
+}
diff --git a/pkgs/tools/system/foreman/Gemfile b/pkgs/tools/system/foreman/Gemfile
deleted file mode 100644
index e25e6d790fc0..000000000000
--- a/pkgs/tools/system/foreman/Gemfile
+++ /dev/null
@@ -1,3 +0,0 @@
-source "https://rubygems.org"
-
-gem "foreman"
diff --git a/pkgs/tools/system/foreman/Gemfile.lock b/pkgs/tools/system/foreman/Gemfile.lock
deleted file mode 100644
index dac60786a63f..000000000000
--- a/pkgs/tools/system/foreman/Gemfile.lock
+++ /dev/null
@@ -1,17 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    foreman (0.87.2)
-
-PLATFORMS
-  aarch64-darwin
-  aarch64-linux
-  ruby
-  x86_64-darwin
-  x86_64-linux
-
-DEPENDENCIES
-  foreman
-
-BUNDLED WITH
-   2.2.20
diff --git a/pkgs/tools/system/foreman/default.nix b/pkgs/tools/system/foreman/default.nix
deleted file mode 100644
index 8a7cfde32ee0..000000000000
--- a/pkgs/tools/system/foreman/default.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-{ bundlerEnv, lib, ruby }:
-
-bundlerEnv {
-  inherit ruby;
-  pname = "foreman";
-  gemdir = ./.;
-
-  meta = with lib; {
-    description = "Process manager for applications with multiple components";
-    homepage = "https://github.com/ddollar/foreman";
-    license = licenses.mit;
-    maintainers = with maintainers; [ zimbatm ];
-    platforms = ruby.meta.platforms;
-    mainProgram = "foreman";
-  };
-}
diff --git a/pkgs/tools/system/foreman/gemset.nix b/pkgs/tools/system/foreman/gemset.nix
deleted file mode 100644
index d5b053daf4c0..000000000000
--- a/pkgs/tools/system/foreman/gemset.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{
-  foreman = {
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0szgxvnzwkzrfbq5dkwa98mig78aqglfy6irdsvq1gq045pbq9r7";
-      type = "gem";
-    };
-    version = "0.87.2";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bee49333e0b8..7bb2f69881c2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18351,8 +18351,6 @@ with pkgs;
 
   fly = callPackage ../development/tools/continuous-integration/fly { };
 
-  foreman = callPackage ../tools/system/foreman { };
-
   fprettify = callPackage ../development/tools/fprettify { };
 
   framac = callPackage ../development/tools/analysis/frama-c { };
