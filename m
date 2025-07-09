From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayback_machine_downloader: migrate to by-name
Date: Wed, 09 Jul 2025 15:05:28 +0000
Message-ID: <423806.patch.4e30d9b75e37@nixpkgs.nixlore.dev>
In-Reply-To: <423806@nixpkgs.nixlore.dev>
References: <423806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423806/commits/4e30d9b75e378cba3250067c87df8070a14cdcba
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wayback_machine_downloader/Gemfile        |  4 ----
 .../wayback_machine_downloader/Gemfile.lock   | 13 ------------
 .../wayback_machine_downloader/default.nix    | 21 -------------------
 .../wayback_machine_downloader/gemset.nix     | 12 -----------
 .../wa/wayback_machine_downloader/Gemfile     |  4 ++++
 .../wayback_machine_downloader/Gemfile.lock   | 13 ++++++++++++
 .../wa/wayback_machine_downloader/gemset.nix  | 12 +++++++++++
 .../wa/wayback_machine_downloader/package.nix | 21 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 --
 9 files changed, 50 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/applications/networking/wayback_machine_downloader/Gemfile
 delete mode 100644 pkgs/applications/networking/wayback_machine_downloader/Gemfile.lock
 delete mode 100644 pkgs/applications/networking/wayback_machine_downloader/default.nix
 delete mode 100644 pkgs/applications/networking/wayback_machine_downloader/gemset.nix
 create mode 100644 pkgs/by-name/wa/wayback_machine_downloader/Gemfile
 create mode 100644 pkgs/by-name/wa/wayback_machine_downloader/Gemfile.lock
 create mode 100644 pkgs/by-name/wa/wayback_machine_downloader/gemset.nix
 create mode 100644 pkgs/by-name/wa/wayback_machine_downloader/package.nix

diff --git a/pkgs/applications/networking/wayback_machine_downloader/Gemfile b/pkgs/applications/networking/wayback_machine_downloader/Gemfile
deleted file mode 100644
index 3625511551d3..000000000000
--- a/pkgs/applications/networking/wayback_machine_downloader/Gemfile
+++ /dev/null
@@ -1,4 +0,0 @@
-# frozen_string_literal: true
-
-source 'https://rubygems.org'
-gem 'wayback_machine_downloader'
diff --git a/pkgs/applications/networking/wayback_machine_downloader/Gemfile.lock b/pkgs/applications/networking/wayback_machine_downloader/Gemfile.lock
deleted file mode 100644
index 936e10996fb3..000000000000
--- a/pkgs/applications/networking/wayback_machine_downloader/Gemfile.lock
+++ /dev/null
@@ -1,13 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    wayback_machine_downloader (2.3.1)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  wayback_machine_downloader
-
-BUNDLED WITH
-   2.3.6
diff --git a/pkgs/applications/networking/wayback_machine_downloader/default.nix b/pkgs/applications/networking/wayback_machine_downloader/default.nix
deleted file mode 100644
index d2f0e3a5e30e..000000000000
--- a/pkgs/applications/networking/wayback_machine_downloader/default.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{
-  lib,
-  bundlerApp,
-  bundlerUpdateScript,
-}:
-bundlerApp {
-  pname = "wayback_machine_downloader";
-  exes = [ "wayback_machine_downloader" ];
-  gemdir = ./.;
-
-  passthru.updateScript = bundlerUpdateScript "wayback_machine_downloader";
-
-  meta = with lib; {
-    description = "Download websites from the Internet Archive Wayback Machine";
-    homepage = "https://github.com/hartator/wayback-machine-downloader";
-    license = licenses.mit;
-    maintainers = [ maintainers.manveru ];
-    platforms = platforms.all;
-    mainProgram = "wayback_machine_downloader";
-  };
-}
diff --git a/pkgs/applications/networking/wayback_machine_downloader/gemset.nix b/pkgs/applications/networking/wayback_machine_downloader/gemset.nix
deleted file mode 100644
index 2fab9ad3a71f..000000000000
--- a/pkgs/applications/networking/wayback_machine_downloader/gemset.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{
-  wayback_machine_downloader = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "170426sashqc2k2angg8d0bhs7spi1x1isv6cyk2hif0l6xxm3cm";
-      type = "gem";
-    };
-    version = "2.3.1";
-  };
-}
diff --git a/pkgs/by-name/wa/wayback_machine_downloader/Gemfile b/pkgs/by-name/wa/wayback_machine_downloader/Gemfile
new file mode 100644
index 000000000000..3625511551d3
--- /dev/null
+++ b/pkgs/by-name/wa/wayback_machine_downloader/Gemfile
@@ -0,0 +1,4 @@
+# frozen_string_literal: true
+
+source 'https://rubygems.org'
+gem 'wayback_machine_downloader'
diff --git a/pkgs/by-name/wa/wayback_machine_downloader/Gemfile.lock b/pkgs/by-name/wa/wayback_machine_downloader/Gemfile.lock
new file mode 100644
index 000000000000..1c18eefd11bd
--- /dev/null
+++ b/pkgs/by-name/wa/wayback_machine_downloader/Gemfile.lock
@@ -0,0 +1,13 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    wayback_machine_downloader (2.3.1)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  wayback_machine_downloader
+
+BUNDLED WITH
+   2.6.9
diff --git a/pkgs/by-name/wa/wayback_machine_downloader/gemset.nix b/pkgs/by-name/wa/wayback_machine_downloader/gemset.nix
new file mode 100644
index 000000000000..2fab9ad3a71f
--- /dev/null
+++ b/pkgs/by-name/wa/wayback_machine_downloader/gemset.nix
@@ -0,0 +1,12 @@
+{
+  wayback_machine_downloader = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "170426sashqc2k2angg8d0bhs7spi1x1isv6cyk2hif0l6xxm3cm";
+      type = "gem";
+    };
+    version = "2.3.1";
+  };
+}
diff --git a/pkgs/by-name/wa/wayback_machine_downloader/package.nix b/pkgs/by-name/wa/wayback_machine_downloader/package.nix
new file mode 100644
index 000000000000..d2f0e3a5e30e
--- /dev/null
+++ b/pkgs/by-name/wa/wayback_machine_downloader/package.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  bundlerApp,
+  bundlerUpdateScript,
+}:
+bundlerApp {
+  pname = "wayback_machine_downloader";
+  exes = [ "wayback_machine_downloader" ];
+  gemdir = ./.;
+
+  passthru.updateScript = bundlerUpdateScript "wayback_machine_downloader";
+
+  meta = with lib; {
+    description = "Download websites from the Internet Archive Wayback Machine";
+    homepage = "https://github.com/hartator/wayback-machine-downloader";
+    license = licenses.mit;
+    maintainers = [ maintainers.manveru ];
+    platforms = platforms.all;
+    mainProgram = "wayback_machine_downloader";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f2c1dbde6923..49ed86feb803 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4218,8 +4218,6 @@ with pkgs;
 
   quota = if stdenv.hostPlatform.isLinux then linuxquota else unixtools.quota;
 
-  wayback_machine_downloader = callPackage ../applications/networking/wayback_machine_downloader { };
-
   radeon-profile = libsForQt5.callPackage ../tools/misc/radeon-profile { };
 
   rainbowstream = with python3.pkgs; toPythonApplication rainbowstream;
