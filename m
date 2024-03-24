From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] facter: move to pkgs/by-name
Date: Sun, 24 Mar 2024 15:56:11 +0000
Message-ID: <298667.patch.fe26578be988@nixpkgs.nixlore.dev>
In-Reply-To: <298667@nixpkgs.nixlore.dev>
References: <298667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298667/commits/fe26578be988f00bd629d7775a04c7ae87c3574e
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/facter/Gemfile        |  5 ++
 pkgs/by-name/fa/facter/Gemfile.lock   | 17 +++++++
 pkgs/by-name/fa/facter/gemset.nix     | 33 ++++++++++++++
 pkgs/by-name/fa/facter/package.nix    | 66 +++++++++++++++++++++++++++
 pkgs/tools/system/facter/Gemfile      |  5 --
 pkgs/tools/system/facter/Gemfile.lock | 17 -------
 pkgs/tools/system/facter/default.nix  | 66 ---------------------------
 pkgs/tools/system/facter/gemset.nix   | 33 --------------
 pkgs/top-level/all-packages.nix       |  2 -
 9 files changed, 121 insertions(+), 123 deletions(-)
 create mode 100644 pkgs/by-name/fa/facter/Gemfile
 create mode 100644 pkgs/by-name/fa/facter/Gemfile.lock
 create mode 100644 pkgs/by-name/fa/facter/gemset.nix
 create mode 100644 pkgs/by-name/fa/facter/package.nix
 delete mode 100644 pkgs/tools/system/facter/Gemfile
 delete mode 100644 pkgs/tools/system/facter/Gemfile.lock
 delete mode 100644 pkgs/tools/system/facter/default.nix
 delete mode 100644 pkgs/tools/system/facter/gemset.nix

diff --git a/pkgs/by-name/fa/facter/Gemfile b/pkgs/by-name/fa/facter/Gemfile
new file mode 100644
index 000000000000..eff7af10b5d6
--- /dev/null
+++ b/pkgs/by-name/fa/facter/Gemfile
@@ -0,0 +1,5 @@
+# frozen_string_literal: true
+
+source "https://rubygems.org"
+
+gem "facter"
diff --git a/pkgs/by-name/fa/facter/Gemfile.lock b/pkgs/by-name/fa/facter/Gemfile.lock
new file mode 100644
index 000000000000..d980285ae0f3
--- /dev/null
+++ b/pkgs/by-name/fa/facter/Gemfile.lock
@@ -0,0 +1,17 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    facter (4.6.1)
+      hocon (~> 1.3)
+      thor (>= 1.0.1, < 2.0)
+    hocon (1.4.0)
+    thor (1.3.1)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  facter
+
+BUNDLED WITH
+   2.5.6
diff --git a/pkgs/by-name/fa/facter/gemset.nix b/pkgs/by-name/fa/facter/gemset.nix
new file mode 100644
index 000000000000..6f1cf7a2b8b0
--- /dev/null
+++ b/pkgs/by-name/fa/facter/gemset.nix
@@ -0,0 +1,33 @@
+{
+  facter = {
+    dependencies = ["hocon" "thor"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0pxpldfcf40dr9khra3sa131ij7gzd97bba2vpw89c785pl736a7";
+      type = "gem";
+    };
+    version = "4.6.1";
+  };
+  hocon = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "106dmzsl1bxkqw5xaif012nwwfr3k9wff32cqc77ibjngknj6477";
+      type = "gem";
+    };
+    version = "1.4.0";
+  };
+  thor = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1vq1fjp45az9hfp6fxljhdrkv75cvbab1jfrwcw738pnsiqk8zps";
+      type = "gem";
+    };
+    version = "1.3.1";
+  };
+}
diff --git a/pkgs/by-name/fa/facter/package.nix b/pkgs/by-name/fa/facter/package.nix
new file mode 100644
index 000000000000..38d037c53efb
--- /dev/null
+++ b/pkgs/by-name/fa/facter/package.nix
@@ -0,0 +1,66 @@
+{
+  bundlerApp,
+  bundlerUpdateScript,
+  coreutils,
+  facter,
+  gnugrep,
+  iproute2,
+  lib,
+  makeWrapper,
+  nettools,
+  pciutils,
+  procps,
+  stdenv,
+  testers,
+  util-linux,
+  virt-what,
+  zfs,
+}:
+
+bundlerApp {
+  pname = "facter";
+  gemdir = ./.;
+  exes = [ "facter" ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postBuild =
+    let
+      runtimeDependencies =
+        [
+          coreutils
+          gnugrep
+          nettools
+          pciutils
+          procps
+          util-linux
+        ]
+        ++ lib.optionals stdenv.isLinux [
+          iproute2
+          virt-what
+          zfs
+        ];
+    in
+    ''
+      wrapProgram $out/bin/facter --prefix PATH : ${lib.makeBinPath runtimeDependencies}
+    '';
+
+  passthru = {
+    tests.version = testers.testVersion {
+      command = "${lib.getExe facter} --version";
+      package = facter;
+      version = (import ./gemset.nix).facter.version;
+    };
+    updateScript = bundlerUpdateScript "facter";
+  };
+
+  meta = {
+    changelog = "https://www.puppet.com/docs/puppet/latest/release_notes_facter.html";
+    description = "A system inventory tool";
+    homepage = "https://github.com/puppetlabs/facter";
+    license = lib.licenses.asl20;
+    mainProgram = "facter";
+    maintainers = with lib.maintainers; [ womfoo anthonyroussel ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/tools/system/facter/Gemfile b/pkgs/tools/system/facter/Gemfile
deleted file mode 100644
index eff7af10b5d6..000000000000
--- a/pkgs/tools/system/facter/Gemfile
+++ /dev/null
@@ -1,5 +0,0 @@
-# frozen_string_literal: true
-
-source "https://rubygems.org"
-
-gem "facter"
diff --git a/pkgs/tools/system/facter/Gemfile.lock b/pkgs/tools/system/facter/Gemfile.lock
deleted file mode 100644
index d980285ae0f3..000000000000
--- a/pkgs/tools/system/facter/Gemfile.lock
+++ /dev/null
@@ -1,17 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    facter (4.6.1)
-      hocon (~> 1.3)
-      thor (>= 1.0.1, < 2.0)
-    hocon (1.4.0)
-    thor (1.3.1)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  facter
-
-BUNDLED WITH
-   2.5.6
diff --git a/pkgs/tools/system/facter/default.nix b/pkgs/tools/system/facter/default.nix
deleted file mode 100644
index 38d037c53efb..000000000000
--- a/pkgs/tools/system/facter/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  bundlerApp,
-  bundlerUpdateScript,
-  coreutils,
-  facter,
-  gnugrep,
-  iproute2,
-  lib,
-  makeWrapper,
-  nettools,
-  pciutils,
-  procps,
-  stdenv,
-  testers,
-  util-linux,
-  virt-what,
-  zfs,
-}:
-
-bundlerApp {
-  pname = "facter";
-  gemdir = ./.;
-  exes = [ "facter" ];
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  postBuild =
-    let
-      runtimeDependencies =
-        [
-          coreutils
-          gnugrep
-          nettools
-          pciutils
-          procps
-          util-linux
-        ]
-        ++ lib.optionals stdenv.isLinux [
-          iproute2
-          virt-what
-          zfs
-        ];
-    in
-    ''
-      wrapProgram $out/bin/facter --prefix PATH : ${lib.makeBinPath runtimeDependencies}
-    '';
-
-  passthru = {
-    tests.version = testers.testVersion {
-      command = "${lib.getExe facter} --version";
-      package = facter;
-      version = (import ./gemset.nix).facter.version;
-    };
-    updateScript = bundlerUpdateScript "facter";
-  };
-
-  meta = {
-    changelog = "https://www.puppet.com/docs/puppet/latest/release_notes_facter.html";
-    description = "A system inventory tool";
-    homepage = "https://github.com/puppetlabs/facter";
-    license = lib.licenses.asl20;
-    mainProgram = "facter";
-    maintainers = with lib.maintainers; [ womfoo anthonyroussel ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/tools/system/facter/gemset.nix b/pkgs/tools/system/facter/gemset.nix
deleted file mode 100644
index 6f1cf7a2b8b0..000000000000
--- a/pkgs/tools/system/facter/gemset.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  facter = {
-    dependencies = ["hocon" "thor"];
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0pxpldfcf40dr9khra3sa131ij7gzd97bba2vpw89c785pl736a7";
-      type = "gem";
-    };
-    version = "4.6.1";
-  };
-  hocon = {
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "106dmzsl1bxkqw5xaif012nwwfr3k9wff32cqc77ibjngknj6477";
-      type = "gem";
-    };
-    version = "1.4.0";
-  };
-  thor = {
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1vq1fjp45az9hfp6fxljhdrkv75cvbab1jfrwcw738pnsiqk8zps";
-      type = "gem";
-    };
-    version = "1.3.1";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 690d87da8118..2763750b2344 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5271,8 +5271,6 @@ with pkgs;
 
   facedetect = callPackage ../tools/graphics/facedetect { };
 
-  facter = callPackage ../tools/system/facter { };
-
   faketty = callPackage ../tools/misc/faketty { };
 
   fasd = callPackage ../tools/misc/fasd { };
