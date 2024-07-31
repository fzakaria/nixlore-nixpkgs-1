From: "amesgen" <amesgen@amesgen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] gh-dash: move to by-name
Date: Wed, 31 Jul 2024 20:35:27 +0000
Message-ID: <331374.patch.5781e6b0049b@nixpkgs.nixlore.dev>
In-Reply-To: <331374@nixpkgs.nixlore.dev>
References: <331374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331374/commits/5781e6b0049bf47e5d46196147842f3fcfa26c72
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-dash/package.nix | 39 +++++++++++++++++++++++++++++
 pkgs/tools/misc/gh-dash/default.nix | 39 -----------------------------
 pkgs/top-level/all-packages.nix     |  2 --
 3 files changed, 39 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/by-name/gh/gh-dash/package.nix
 delete mode 100644 pkgs/tools/misc/gh-dash/default.nix

diff --git a/pkgs/by-name/gh/gh-dash/package.nix b/pkgs/by-name/gh/gh-dash/package.nix
new file mode 100644
index 000000000000..904a010e0b5e
--- /dev/null
+++ b/pkgs/by-name/gh/gh-dash/package.nix
@@ -0,0 +1,39 @@
+{ lib
+, fetchFromGitHub
+, buildGoModule
+, testers
+, gh-dash
+}:
+
+buildGoModule rec {
+  pname = "gh-dash";
+  version = "4.5.0";
+
+  src = fetchFromGitHub {
+    owner = "dlvhdr";
+    repo = "gh-dash";
+    rev = "v${version}";
+    hash = "sha256-zLKQbw9d20KKuK5j9RhZPLSDRrw5SQ8vycIEfRmUEzI=";
+  };
+
+  vendorHash = "sha256-JOd2czYWVgE1jBfeuoVRp+oE/asyk50o5Pf021jD5mY=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/dlvhdr/gh-dash/v4/cmd.Version=${version}"
+  ];
+
+  passthru.tests = {
+    version = testers.testVersion { package = gh-dash; };
+  };
+
+  meta = {
+    changelog = "https://github.com/dlvhdr/gh-dash/releases/tag/${src.rev}";
+    description = "Github Cli extension to display a dashboard with pull requests and issues";
+    homepage = "https://github.com/dlvhdr/gh-dash";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ amesgen ];
+    mainProgram = "gh-dash";
+  };
+}
diff --git a/pkgs/tools/misc/gh-dash/default.nix b/pkgs/tools/misc/gh-dash/default.nix
deleted file mode 100644
index 904a010e0b5e..000000000000
--- a/pkgs/tools/misc/gh-dash/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib
-, fetchFromGitHub
-, buildGoModule
-, testers
-, gh-dash
-}:
-
-buildGoModule rec {
-  pname = "gh-dash";
-  version = "4.5.0";
-
-  src = fetchFromGitHub {
-    owner = "dlvhdr";
-    repo = "gh-dash";
-    rev = "v${version}";
-    hash = "sha256-zLKQbw9d20KKuK5j9RhZPLSDRrw5SQ8vycIEfRmUEzI=";
-  };
-
-  vendorHash = "sha256-JOd2czYWVgE1jBfeuoVRp+oE/asyk50o5Pf021jD5mY=";
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/dlvhdr/gh-dash/v4/cmd.Version=${version}"
-  ];
-
-  passthru.tests = {
-    version = testers.testVersion { package = gh-dash; };
-  };
-
-  meta = {
-    changelog = "https://github.com/dlvhdr/gh-dash/releases/tag/${src.rev}";
-    description = "Github Cli extension to display a dashboard with pull requests and issues";
-    homepage = "https://github.com/dlvhdr/gh-dash";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ amesgen ];
-    mainProgram = "gh-dash";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 43aa1cedfbcc..7045414b4b86 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1787,8 +1787,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  gh-dash = callPackage ../tools/misc/gh-dash { };
-
   gh-markdown-preview = callPackage ../tools/misc/gh-markdown-preview { };
 
   ghostie = callPackage ../tools/misc/ghostie { };
