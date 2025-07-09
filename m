From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] matter-compiler: migrate to by-name
Date: Wed, 09 Jul 2025 14:50:00 +0000
Message-ID: <423802.patch.39ba1d7e20dd@nixpkgs.nixlore.dev>
In-Reply-To: <423802@nixpkgs.nixlore.dev>
References: <423802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423802/commits/39ba1d7e20dd581617a35a1b91e0a5575e85d34c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matter-compiler/Gemfile       |  3 ++
 pkgs/by-name/ma/matter-compiler/Gemfile.lock  | 13 +++++++++
 pkgs/by-name/ma/matter-compiler/gemset.nix    | 12 ++++++++
 pkgs/by-name/ma/matter-compiler/package.nix   | 28 +++++++++++++++++++
 .../compilers/matter-compiler/Gemfile         |  3 --
 .../compilers/matter-compiler/Gemfile.lock    | 13 ---------
 .../compilers/matter-compiler/default.nix     | 28 -------------------
 .../compilers/matter-compiler/gemset.nix      | 12 --------
 pkgs/top-level/all-packages.nix               |  2 --
 9 files changed, 56 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/by-name/ma/matter-compiler/Gemfile
 create mode 100644 pkgs/by-name/ma/matter-compiler/Gemfile.lock
 create mode 100644 pkgs/by-name/ma/matter-compiler/gemset.nix
 create mode 100644 pkgs/by-name/ma/matter-compiler/package.nix
 delete mode 100644 pkgs/development/compilers/matter-compiler/Gemfile
 delete mode 100644 pkgs/development/compilers/matter-compiler/Gemfile.lock
 delete mode 100644 pkgs/development/compilers/matter-compiler/default.nix
 delete mode 100644 pkgs/development/compilers/matter-compiler/gemset.nix

diff --git a/pkgs/by-name/ma/matter-compiler/Gemfile b/pkgs/by-name/ma/matter-compiler/Gemfile
new file mode 100644
index 000000000000..21ec23452055
--- /dev/null
+++ b/pkgs/by-name/ma/matter-compiler/Gemfile
@@ -0,0 +1,3 @@
+source "https://rubygems.org"
+
+gem 'matter_compiler'
diff --git a/pkgs/by-name/ma/matter-compiler/Gemfile.lock b/pkgs/by-name/ma/matter-compiler/Gemfile.lock
new file mode 100644
index 000000000000..230b99d91a63
--- /dev/null
+++ b/pkgs/by-name/ma/matter-compiler/Gemfile.lock
@@ -0,0 +1,13 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    matter_compiler (0.5.1)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  matter_compiler
+
+BUNDLED WITH
+   2.1.4
diff --git a/pkgs/by-name/ma/matter-compiler/gemset.nix b/pkgs/by-name/ma/matter-compiler/gemset.nix
new file mode 100644
index 000000000000..739f664a7dc6
--- /dev/null
+++ b/pkgs/by-name/ma/matter-compiler/gemset.nix
@@ -0,0 +1,12 @@
+{
+  matter_compiler = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "16501zdiqxk34v2d0nlbwrcrjm6g57hrsmsw0crwssn29v5zbykf";
+      type = "gem";
+    };
+    version = "0.5.1";
+  };
+}
diff --git a/pkgs/by-name/ma/matter-compiler/package.nix b/pkgs/by-name/ma/matter-compiler/package.nix
new file mode 100644
index 000000000000..b00c26c0ba5f
--- /dev/null
+++ b/pkgs/by-name/ma/matter-compiler/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  bundlerApp,
+  bundlerUpdateScript,
+}:
+
+bundlerApp {
+  pname = "matter_compiler";
+  gemdir = ./.;
+  exes = [ "matter_compiler" ];
+
+  passthru.updateScript = bundlerUpdateScript "matter-compiler";
+
+  meta = with lib; {
+    description = ''
+      Matter Compiler is a API Blueprint AST Media Types to API Blueprint conversion tool.
+      It composes an API blueprint from its serialzed AST media-type.
+    '';
+    homepage = "https://github.com/apiaryio/matter_compiler/";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      rvlander
+      manveru
+      nicknovitski
+    ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/compilers/matter-compiler/Gemfile b/pkgs/development/compilers/matter-compiler/Gemfile
deleted file mode 100644
index 21ec23452055..000000000000
--- a/pkgs/development/compilers/matter-compiler/Gemfile
+++ /dev/null
@@ -1,3 +0,0 @@
-source "https://rubygems.org"
-
-gem 'matter_compiler'
diff --git a/pkgs/development/compilers/matter-compiler/Gemfile.lock b/pkgs/development/compilers/matter-compiler/Gemfile.lock
deleted file mode 100644
index 230b99d91a63..000000000000
--- a/pkgs/development/compilers/matter-compiler/Gemfile.lock
+++ /dev/null
@@ -1,13 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    matter_compiler (0.5.1)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  matter_compiler
-
-BUNDLED WITH
-   2.1.4
diff --git a/pkgs/development/compilers/matter-compiler/default.nix b/pkgs/development/compilers/matter-compiler/default.nix
deleted file mode 100644
index b00c26c0ba5f..000000000000
--- a/pkgs/development/compilers/matter-compiler/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  bundlerApp,
-  bundlerUpdateScript,
-}:
-
-bundlerApp {
-  pname = "matter_compiler";
-  gemdir = ./.;
-  exes = [ "matter_compiler" ];
-
-  passthru.updateScript = bundlerUpdateScript "matter-compiler";
-
-  meta = with lib; {
-    description = ''
-      Matter Compiler is a API Blueprint AST Media Types to API Blueprint conversion tool.
-      It composes an API blueprint from its serialzed AST media-type.
-    '';
-    homepage = "https://github.com/apiaryio/matter_compiler/";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      rvlander
-      manveru
-      nicknovitski
-    ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/development/compilers/matter-compiler/gemset.nix b/pkgs/development/compilers/matter-compiler/gemset.nix
deleted file mode 100644
index 739f664a7dc6..000000000000
--- a/pkgs/development/compilers/matter-compiler/gemset.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{
-  matter_compiler = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "16501zdiqxk34v2d0nlbwrcrjm6g57hrsmsw0crwssn29v5zbykf";
-      type = "gem";
-    };
-    version = "0.5.1";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f2c1dbde6923..b17ee6e8af89 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7094,8 +7094,6 @@ with pkgs;
       }
   );
 
-  matter-compiler = callPackage ../development/compilers/matter-compiler { };
-
   chromedriver = callPackage ../development/tools/selenium/chromedriver { };
 
   chruby = callPackage ../development/tools/misc/chruby { rubies = null; };
