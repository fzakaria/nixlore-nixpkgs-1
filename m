From: "Benedikt Broich" <b.broich@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] twitch-cli: move to by-name
Date: Tue, 08 Oct 2024 10:11:03 +0000
Message-ID: <347265.patch.38e707918b5b@nixpkgs.nixlore.dev>
In-Reply-To: <347265@nixpkgs.nixlore.dev>
References: <347265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347265/commits/38e707918b5bf02d3dfd188bd8785268799cac1b
X-GitHub-Login: BenediktBroich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tw/twitch-cli/application-name.patch      | 13 +++++
 pkgs/by-name/tw/twitch-cli/package.nix        | 50 +++++++++++++++++++
 .../tools/twitch-cli/application-name.patch   | 13 -----
 pkgs/development/tools/twitch-cli/default.nix | 50 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 63 insertions(+), 65 deletions(-)
 create mode 100644 pkgs/by-name/tw/twitch-cli/application-name.patch
 create mode 100644 pkgs/by-name/tw/twitch-cli/package.nix
 delete mode 100644 pkgs/development/tools/twitch-cli/application-name.patch
 delete mode 100644 pkgs/development/tools/twitch-cli/default.nix

diff --git a/pkgs/by-name/tw/twitch-cli/application-name.patch b/pkgs/by-name/tw/twitch-cli/application-name.patch
new file mode 100644
index 000000000000..0d80e7252c88
--- /dev/null
+++ b/pkgs/by-name/tw/twitch-cli/application-name.patch
@@ -0,0 +1,13 @@
+diff --git a/cmd/root.go b/cmd/root.go
+index 3d85c19..cbbe40c 100644
+--- a/cmd/root.go
++++ b/cmd/root.go
+@@ -16,7 +16,7 @@ import (
+ var cfgFile string
+ 
+ var rootCmd = &cobra.Command{
+-	Use:   "twitch",
++	Use:   "twitch-cli",
+ 	Short: "A simple CLI tool for the New Twitch API and Webhook products.",
+ }
+ 
diff --git a/pkgs/by-name/tw/twitch-cli/package.nix b/pkgs/by-name/tw/twitch-cli/package.nix
new file mode 100644
index 000000000000..c8dbc9b42d14
--- /dev/null
+++ b/pkgs/by-name/tw/twitch-cli/package.nix
@@ -0,0 +1,50 @@
+{ buildGoModule
+, fetchFromGitHub
+, lib
+, testers
+, twitch-cli
+}:
+
+buildGoModule rec {
+  pname = "twitch-cli";
+  version = "1.1.24";
+
+  src = fetchFromGitHub {
+    owner = "twitchdev";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-kRyJl2SxppVGCO/6wrsb8cO+wpBT1nBsyI/JsPRYzMc=";
+  };
+
+  patches = [
+    ./application-name.patch
+  ];
+
+  vendorHash = "sha256-Z5bWS4oqjkEfOsvBzupKKnF6rJPU0TLVdwxDkIKcBQY=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.buildVersion=${version}"
+  ];
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  __darwinAllowLocalNetworking = true;
+
+  passthru.tests.version = testers.testVersion {
+    package = twitch-cli;
+    command = "HOME=$(mktemp -d) ${pname} version";
+    version = "${pname}/${version}";
+  };
+
+  meta = with lib; {
+    description = "Official Twitch CLI to make developing on Twitch easier";
+    mainProgram = "twitch-cli";
+    homepage = "https://github.com/twitchdev/twitch-cli";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ benediktbroich ];
+  };
+}
diff --git a/pkgs/development/tools/twitch-cli/application-name.patch b/pkgs/development/tools/twitch-cli/application-name.patch
deleted file mode 100644
index 0d80e7252c88..000000000000
--- a/pkgs/development/tools/twitch-cli/application-name.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/cmd/root.go b/cmd/root.go
-index 3d85c19..cbbe40c 100644
---- a/cmd/root.go
-+++ b/cmd/root.go
-@@ -16,7 +16,7 @@ import (
- var cfgFile string
- 
- var rootCmd = &cobra.Command{
--	Use:   "twitch",
-+	Use:   "twitch-cli",
- 	Short: "A simple CLI tool for the New Twitch API and Webhook products.",
- }
- 
diff --git a/pkgs/development/tools/twitch-cli/default.nix b/pkgs/development/tools/twitch-cli/default.nix
deleted file mode 100644
index c8dbc9b42d14..000000000000
--- a/pkgs/development/tools/twitch-cli/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{ buildGoModule
-, fetchFromGitHub
-, lib
-, testers
-, twitch-cli
-}:
-
-buildGoModule rec {
-  pname = "twitch-cli";
-  version = "1.1.24";
-
-  src = fetchFromGitHub {
-    owner = "twitchdev";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-kRyJl2SxppVGCO/6wrsb8cO+wpBT1nBsyI/JsPRYzMc=";
-  };
-
-  patches = [
-    ./application-name.patch
-  ];
-
-  vendorHash = "sha256-Z5bWS4oqjkEfOsvBzupKKnF6rJPU0TLVdwxDkIKcBQY=";
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X=main.buildVersion=${version}"
-  ];
-
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
-  __darwinAllowLocalNetworking = true;
-
-  passthru.tests.version = testers.testVersion {
-    package = twitch-cli;
-    command = "HOME=$(mktemp -d) ${pname} version";
-    version = "${pname}/${version}";
-  };
-
-  meta = with lib; {
-    description = "Official Twitch CLI to make developing on Twitch easier";
-    mainProgram = "twitch-cli";
-    homepage = "https://github.com/twitchdev/twitch-cli";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ benediktbroich ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 787f20384e3c..30f69d6fbd2f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38136,8 +38136,6 @@ with pkgs;
 
   tvbrowser = callPackage ../applications/misc/tvbrowser { };
 
-  twitch-cli = callPackage ../development/tools/twitch-cli { };
-
   uacme = callPackage ../tools/admin/uacme { };
 
   ufiformat = callPackage ../tools/system/ufiformat { };
