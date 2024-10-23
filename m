From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] hyfetch: move to by-name
Date: Wed, 23 Oct 2024 22:05:17 +0000
Message-ID: <350800.patch.8a98f989fb9e@nixpkgs.nixlore.dev>
In-Reply-To: <350800@nixpkgs.nixlore.dev>
References: <350800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350800/commits/8a98f989fb9e93668d95c7b44756d75e7447d7dd
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyfetch/package.nix | 46 +++++++++++++++++++++++++++++
 pkgs/tools/misc/hyfetch/default.nix | 46 -----------------------------
 pkgs/top-level/all-packages.nix     |  2 --
 3 files changed, 46 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/hy/hyfetch/package.nix
 delete mode 100644 pkgs/tools/misc/hyfetch/default.nix

diff --git a/pkgs/by-name/hy/hyfetch/package.nix b/pkgs/by-name/hy/hyfetch/package.nix
new file mode 100644
index 000000000000..2e906541bda1
--- /dev/null
+++ b/pkgs/by-name/hy/hyfetch/package.nix
@@ -0,0 +1,46 @@
+{ lib
+, fetchFromGitHub
+, python3
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "hyfetch";
+  version = "1.4.11";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "hykilpikonna";
+    repo = "hyfetch";
+    rev = "refs/tags/${version}";
+    hash = "sha256-xzN/tbS5BUvpKeozesE99gNp3NRDjvf4Qx7BHLc4svo=";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [
+    typing-extensions
+    setuptools
+  ];
+
+  # No test available
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "hyfetch"
+  ];
+
+  meta = with lib; {
+    description = "neofetch with pride flags <3";
+    longDescription = ''
+      HyFetch is a command-line system information tool fork of neofetch.
+      HyFetch displays information about your system next to your OS logo
+      in ASCII representation. The ASCII representation is then colored in
+      the pattern of the pride flag of your choice. The main purpose of
+      HyFetch is to be used in screenshots to show other users what
+      operating system or distribution you are running, what theme or
+      icon set you are using, etc.
+    '';
+    homepage = "https://github.com/hykilpikonna/HyFetch";
+    license = licenses.mit;
+    mainProgram = "hyfetch";
+    maintainers = with maintainers; [ yisuidenghua ];
+  };
+}
diff --git a/pkgs/tools/misc/hyfetch/default.nix b/pkgs/tools/misc/hyfetch/default.nix
deleted file mode 100644
index 2e906541bda1..000000000000
--- a/pkgs/tools/misc/hyfetch/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{ lib
-, fetchFromGitHub
-, python3
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "hyfetch";
-  version = "1.4.11";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "hykilpikonna";
-    repo = "hyfetch";
-    rev = "refs/tags/${version}";
-    hash = "sha256-xzN/tbS5BUvpKeozesE99gNp3NRDjvf4Qx7BHLc4svo=";
-  };
-
-  propagatedBuildInputs = with python3.pkgs; [
-    typing-extensions
-    setuptools
-  ];
-
-  # No test available
-  doCheck = false;
-
-  pythonImportsCheck = [
-    "hyfetch"
-  ];
-
-  meta = with lib; {
-    description = "neofetch with pride flags <3";
-    longDescription = ''
-      HyFetch is a command-line system information tool fork of neofetch.
-      HyFetch displays information about your system next to your OS logo
-      in ASCII representation. The ASCII representation is then colored in
-      the pattern of the pride flag of your choice. The main purpose of
-      HyFetch is to be used in screenshots to show other users what
-      operating system or distribution you are running, what theme or
-      icon set you are using, etc.
-    '';
-    homepage = "https://github.com/hykilpikonna/HyFetch";
-    license = licenses.mit;
-    mainProgram = "hyfetch";
-    maintainers = with maintainers; [ yisuidenghua ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a80d2fc17fa1..088074b9f238 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37129,8 +37129,6 @@ with pkgs;
 
   hplipWithPlugin = hplip.override { withPlugin = true; };
 
-  hyfetch = callPackage ../tools/misc/hyfetch { };
-
   hyperfine = callPackage ../tools/misc/hyperfine {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
