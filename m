From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] puppet-lint: move to pkgs/by-name
Date: Sun, 24 Mar 2024 15:02:52 +0000
Message-ID: <298650.patch.5b7b5e9e1df4@nixpkgs.nixlore.dev>
In-Reply-To: <298650@nixpkgs.nixlore.dev>
References: <298650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298650/commits/5b7b5e9e1df432451ae1d955537b4b9d96bd2233
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/puppet-lint/Gemfile           |  5 ++++
 pkgs/by-name/pu/puppet-lint/Gemfile.lock      | 13 ++++++++
 pkgs/by-name/pu/puppet-lint/gemset.nix        | 12 ++++++++
 pkgs/by-name/pu/puppet-lint/package.nix       | 30 +++++++++++++++++++
 .../tools/puppet/puppet-lint/Gemfile          |  5 ----
 .../tools/puppet/puppet-lint/Gemfile.lock     | 13 --------
 .../tools/puppet/puppet-lint/default.nix      | 30 -------------------
 .../tools/puppet/puppet-lint/gemset.nix       | 12 --------
 pkgs/top-level/all-packages.nix               |  2 --
 9 files changed, 60 insertions(+), 62 deletions(-)
 create mode 100644 pkgs/by-name/pu/puppet-lint/Gemfile
 create mode 100644 pkgs/by-name/pu/puppet-lint/Gemfile.lock
 create mode 100644 pkgs/by-name/pu/puppet-lint/gemset.nix
 create mode 100644 pkgs/by-name/pu/puppet-lint/package.nix
 delete mode 100644 pkgs/development/tools/puppet/puppet-lint/Gemfile
 delete mode 100644 pkgs/development/tools/puppet/puppet-lint/Gemfile.lock
 delete mode 100644 pkgs/development/tools/puppet/puppet-lint/default.nix
 delete mode 100644 pkgs/development/tools/puppet/puppet-lint/gemset.nix

diff --git a/pkgs/by-name/pu/puppet-lint/Gemfile b/pkgs/by-name/pu/puppet-lint/Gemfile
new file mode 100644
index 000000000000..105049819129
--- /dev/null
+++ b/pkgs/by-name/pu/puppet-lint/Gemfile
@@ -0,0 +1,5 @@
+# frozen_string_literal: true
+
+source "https://rubygems.org"
+
+gem "puppet-lint"
diff --git a/pkgs/by-name/pu/puppet-lint/Gemfile.lock b/pkgs/by-name/pu/puppet-lint/Gemfile.lock
new file mode 100644
index 000000000000..61842458aa5b
--- /dev/null
+++ b/pkgs/by-name/pu/puppet-lint/Gemfile.lock
@@ -0,0 +1,13 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    puppet-lint (4.2.4)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  puppet-lint
+
+BUNDLED WITH
+   2.5.6
diff --git a/pkgs/by-name/pu/puppet-lint/gemset.nix b/pkgs/by-name/pu/puppet-lint/gemset.nix
new file mode 100644
index 000000000000..f936a39af0a0
--- /dev/null
+++ b/pkgs/by-name/pu/puppet-lint/gemset.nix
@@ -0,0 +1,12 @@
+{
+  puppet-lint = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1n2pffwxj1n33hc7aw74g6a4gn5v7rawcs7rglidbdq1g4kzd829";
+      type = "gem";
+    };
+    version = "4.2.4";
+  };
+}
diff --git a/pkgs/by-name/pu/puppet-lint/package.nix b/pkgs/by-name/pu/puppet-lint/package.nix
new file mode 100644
index 000000000000..588d9f0c86fa
--- /dev/null
+++ b/pkgs/by-name/pu/puppet-lint/package.nix
@@ -0,0 +1,30 @@
+{
+  bundlerApp,
+  bundlerUpdateScript,
+  lib,
+  puppet-lint,
+  testers,
+}:
+
+bundlerApp {
+  pname = "puppet-lint";
+  gemdir = ./.;
+  exes = [ "puppet-lint" ];
+
+  passthru = {
+    tests.version = testers.testVersion {
+      package = puppet-lint;
+      version = (import ./gemset.nix).puppet-lint.version;
+    };
+    updateScript = bundlerUpdateScript "puppet-lint";
+  };
+
+  meta = {
+    description = "Checks Puppet code against the recommended Puppet language style guide";
+    homepage = "https://github.com/puppetlabs/puppet-lint";
+    changelog = "https://github.com/puppetlabs/puppet-lint/blob/main/CHANGELOG.md";
+    license = lib.licenses.mit;
+    mainProgram = "puppet-lint";
+    maintainers = with lib.maintainers; [ anthonyroussel ];
+  };
+}
diff --git a/pkgs/development/tools/puppet/puppet-lint/Gemfile b/pkgs/development/tools/puppet/puppet-lint/Gemfile
deleted file mode 100644
index 105049819129..000000000000
--- a/pkgs/development/tools/puppet/puppet-lint/Gemfile
+++ /dev/null
@@ -1,5 +0,0 @@
-# frozen_string_literal: true
-
-source "https://rubygems.org"
-
-gem "puppet-lint"
diff --git a/pkgs/development/tools/puppet/puppet-lint/Gemfile.lock b/pkgs/development/tools/puppet/puppet-lint/Gemfile.lock
deleted file mode 100644
index 61842458aa5b..000000000000
--- a/pkgs/development/tools/puppet/puppet-lint/Gemfile.lock
+++ /dev/null
@@ -1,13 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    puppet-lint (4.2.4)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  puppet-lint
-
-BUNDLED WITH
-   2.5.6
diff --git a/pkgs/development/tools/puppet/puppet-lint/default.nix b/pkgs/development/tools/puppet/puppet-lint/default.nix
deleted file mode 100644
index 588d9f0c86fa..000000000000
--- a/pkgs/development/tools/puppet/puppet-lint/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  bundlerApp,
-  bundlerUpdateScript,
-  lib,
-  puppet-lint,
-  testers,
-}:
-
-bundlerApp {
-  pname = "puppet-lint";
-  gemdir = ./.;
-  exes = [ "puppet-lint" ];
-
-  passthru = {
-    tests.version = testers.testVersion {
-      package = puppet-lint;
-      version = (import ./gemset.nix).puppet-lint.version;
-    };
-    updateScript = bundlerUpdateScript "puppet-lint";
-  };
-
-  meta = {
-    description = "Checks Puppet code against the recommended Puppet language style guide";
-    homepage = "https://github.com/puppetlabs/puppet-lint";
-    changelog = "https://github.com/puppetlabs/puppet-lint/blob/main/CHANGELOG.md";
-    license = lib.licenses.mit;
-    mainProgram = "puppet-lint";
-    maintainers = with lib.maintainers; [ anthonyroussel ];
-  };
-}
diff --git a/pkgs/development/tools/puppet/puppet-lint/gemset.nix b/pkgs/development/tools/puppet/puppet-lint/gemset.nix
deleted file mode 100644
index f936a39af0a0..000000000000
--- a/pkgs/development/tools/puppet/puppet-lint/gemset.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{
-  puppet-lint = {
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1n2pffwxj1n33hc7aw74g6a4gn5v7rawcs7rglidbdq1g4kzd829";
-      type = "gem";
-    };
-    version = "4.2.4";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 690d87da8118..2581d85eeba0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19532,8 +19532,6 @@ with pkgs;
 
   puppet-bolt = callPackage ../tools/admin/puppet/puppet-bolt { };
 
-  puppet-lint = callPackage ../development/tools/puppet/puppet-lint { };
-
   puppeteer-cli = callPackage ../tools/graphics/puppeteer-cli { };
 
   pyrseas = callPackage ../development/tools/database/pyrseas { };
