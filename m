From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] completely: move to by-name
Date: Sun, 10 Nov 2024 11:46:37 +0000
Message-ID: <354974.patch.88b620a72b65@nixpkgs.nixlore.dev>
In-Reply-To: <354974@nixpkgs.nixlore.dev>
References: <354974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354974/commits/88b620a72b65e28523f5509809806b5e4766acf0
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/completely/Gemfile      |  2 ++
 pkgs/by-name/co/completely/Gemfile.lock | 20 +++++++++++
 pkgs/by-name/co/completely/gemset.nix   | 44 +++++++++++++++++++++++++
 pkgs/by-name/co/completely/package.nix  | 22 +++++++++++++
 pkgs/tools/misc/completely/Gemfile      |  2 --
 pkgs/tools/misc/completely/Gemfile.lock | 20 -----------
 pkgs/tools/misc/completely/default.nix  | 22 -------------
 pkgs/tools/misc/completely/gemset.nix   | 44 -------------------------
 pkgs/top-level/all-packages.nix         |  2 --
 9 files changed, 88 insertions(+), 90 deletions(-)
 create mode 100644 pkgs/by-name/co/completely/Gemfile
 create mode 100644 pkgs/by-name/co/completely/Gemfile.lock
 create mode 100644 pkgs/by-name/co/completely/gemset.nix
 create mode 100644 pkgs/by-name/co/completely/package.nix
 delete mode 100644 pkgs/tools/misc/completely/Gemfile
 delete mode 100644 pkgs/tools/misc/completely/Gemfile.lock
 delete mode 100644 pkgs/tools/misc/completely/default.nix
 delete mode 100644 pkgs/tools/misc/completely/gemset.nix

diff --git a/pkgs/by-name/co/completely/Gemfile b/pkgs/by-name/co/completely/Gemfile
new file mode 100644
index 000000000000..bfae92920327
--- /dev/null
+++ b/pkgs/by-name/co/completely/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'completely'
diff --git a/pkgs/by-name/co/completely/Gemfile.lock b/pkgs/by-name/co/completely/Gemfile.lock
new file mode 100644
index 000000000000..656c96cbc40c
--- /dev/null
+++ b/pkgs/by-name/co/completely/Gemfile.lock
@@ -0,0 +1,20 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    colsole (0.8.2)
+    completely (0.5.2)
+      colsole (~> 0.6)
+      mister_bin (~> 0.7.2)
+    docopt (0.6.1)
+    mister_bin (0.7.3)
+      colsole (~> 0.7)
+      docopt (~> 0.6)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  completely
+
+BUNDLED WITH
+   2.4.5
diff --git a/pkgs/by-name/co/completely/gemset.nix b/pkgs/by-name/co/completely/gemset.nix
new file mode 100644
index 000000000000..a078a113f6d4
--- /dev/null
+++ b/pkgs/by-name/co/completely/gemset.nix
@@ -0,0 +1,44 @@
+{
+  colsole = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1l29sxy4p9jbvcihckxfsyqx98b8xwzd3hjqvdh1zxw8nv5walnp";
+      type = "gem";
+    };
+    version = "0.8.2";
+  };
+  completely = {
+    dependencies = ["colsole" "mister_bin"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0w7cmmsp9m42c8w4j03kr98zy7x7yszw3qsm3ww600dmc0d0xd2b";
+      type = "gem";
+    };
+    version = "0.5.2";
+  };
+  docopt = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0rvlfbb7kzyagncm4zdpcjwrh682zamgf5rcf5qmj0bd6znkgy3k";
+      type = "gem";
+    };
+    version = "0.6.1";
+  };
+  mister_bin = {
+    dependencies = ["colsole" "docopt"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1f51zs9wjpslhdadp8yfx4ij0jj1ya92cbzqlfd2wfr19wdr2jgd";
+      type = "gem";
+    };
+    version = "0.7.3";
+  };
+}
diff --git a/pkgs/by-name/co/completely/package.nix b/pkgs/by-name/co/completely/package.nix
new file mode 100644
index 000000000000..326887299c0c
--- /dev/null
+++ b/pkgs/by-name/co/completely/package.nix
@@ -0,0 +1,22 @@
+{ lib
+, bundlerApp
+, bundlerUpdateScript
+}:
+
+bundlerApp {
+  pname = "completely";
+
+  gemdir = ./.;
+  exes = [ "completely" ];
+
+  passthru.updateScript = bundlerUpdateScript "completely";
+
+  meta = with lib; {
+    description = "Generate bash completion scripts using a simple configuration file";
+    homepage = "https://github.com/DannyBen/completely";
+    license = licenses.mit;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ zendo ];
+    mainProgram = "completely";
+  };
+}
diff --git a/pkgs/tools/misc/completely/Gemfile b/pkgs/tools/misc/completely/Gemfile
deleted file mode 100644
index bfae92920327..000000000000
--- a/pkgs/tools/misc/completely/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source 'https://rubygems.org'
-gem 'completely'
diff --git a/pkgs/tools/misc/completely/Gemfile.lock b/pkgs/tools/misc/completely/Gemfile.lock
deleted file mode 100644
index 656c96cbc40c..000000000000
--- a/pkgs/tools/misc/completely/Gemfile.lock
+++ /dev/null
@@ -1,20 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    colsole (0.8.2)
-    completely (0.5.2)
-      colsole (~> 0.6)
-      mister_bin (~> 0.7.2)
-    docopt (0.6.1)
-    mister_bin (0.7.3)
-      colsole (~> 0.7)
-      docopt (~> 0.6)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  completely
-
-BUNDLED WITH
-   2.4.5
diff --git a/pkgs/tools/misc/completely/default.nix b/pkgs/tools/misc/completely/default.nix
deleted file mode 100644
index 326887299c0c..000000000000
--- a/pkgs/tools/misc/completely/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{ lib
-, bundlerApp
-, bundlerUpdateScript
-}:
-
-bundlerApp {
-  pname = "completely";
-
-  gemdir = ./.;
-  exes = [ "completely" ];
-
-  passthru.updateScript = bundlerUpdateScript "completely";
-
-  meta = with lib; {
-    description = "Generate bash completion scripts using a simple configuration file";
-    homepage = "https://github.com/DannyBen/completely";
-    license = licenses.mit;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ zendo ];
-    mainProgram = "completely";
-  };
-}
diff --git a/pkgs/tools/misc/completely/gemset.nix b/pkgs/tools/misc/completely/gemset.nix
deleted file mode 100644
index a078a113f6d4..000000000000
--- a/pkgs/tools/misc/completely/gemset.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  colsole = {
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1l29sxy4p9jbvcihckxfsyqx98b8xwzd3hjqvdh1zxw8nv5walnp";
-      type = "gem";
-    };
-    version = "0.8.2";
-  };
-  completely = {
-    dependencies = ["colsole" "mister_bin"];
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0w7cmmsp9m42c8w4j03kr98zy7x7yszw3qsm3ww600dmc0d0xd2b";
-      type = "gem";
-    };
-    version = "0.5.2";
-  };
-  docopt = {
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0rvlfbb7kzyagncm4zdpcjwrh682zamgf5rcf5qmj0bd6znkgy3k";
-      type = "gem";
-    };
-    version = "0.6.1";
-  };
-  mister_bin = {
-    dependencies = ["colsole" "docopt"];
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1f51zs9wjpslhdadp8yfx4ij0jj1ya92cbzqlfd2wfr19wdr2jgd";
-      type = "gem";
-    };
-    version = "0.7.3";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b3226511390c..73725413db7b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13763,8 +13763,6 @@ with pkgs;
 
   communi = libsForQt5.callPackage ../applications/networking/irc/communi { };
 
-  completely = callPackage ../tools/misc/completely { };
-
   confclerk = libsForQt5.callPackage ../applications/misc/confclerk { };
 
   copyq = qt6Packages.callPackage ../applications/misc/copyq { };
