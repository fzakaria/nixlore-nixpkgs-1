From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] badchars: migrate to pkgs/by-name
Date: Sun, 05 Jan 2025 21:03:47 +0000
Message-ID: <371253.patch.9b4fbc7af923@nixpkgs.nixlore.dev>
In-Reply-To: <371253@nixpkgs.nixlore.dev>
References: <371253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371253/commits/9b4fbc7af92396fee1f1a5b62fa5aa7488770108
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/badchars/package.nix     | 39 ++++++++++++++++++++++++
 pkgs/tools/security/badchars/default.nix | 38 -----------------------
 pkgs/top-level/all-packages.nix          |  2 --
 3 files changed, 39 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/by-name/ba/badchars/package.nix
 delete mode 100644 pkgs/tools/security/badchars/default.nix

diff --git a/pkgs/by-name/ba/badchars/package.nix b/pkgs/by-name/ba/badchars/package.nix
new file mode 100644
index 000000000000..a127cdc3e473
--- /dev/null
+++ b/pkgs/by-name/ba/badchars/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitHub,
+  gitUpdater,
+  python3,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "badchars";
+  version = "0.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "cytopia";
+    repo = "badchars";
+    tag = version;
+    hash = "sha256-VWe3k34snEviBK7VBCDTWAu3YjZfh1gXHXjlnFlefJw=";
+  };
+
+  build-system = with python3.pkgs; [ setuptools ];
+
+  # no tests are available and it can't be imported (it's only a script, not a module)
+  doCheck = false;
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "HEX badchar generator for different programming languages";
+    longDescription = ''
+      A HEX bad char generator to instruct encoders such as shikata-ga-nai to
+      transform those to other chars.
+    '';
+    homepage = "https://github.com/cytopia/badchars";
+    changelog = "https://github.com/cytopia/badchars/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "badchars";
+  };
+}
diff --git a/pkgs/tools/security/badchars/default.nix b/pkgs/tools/security/badchars/default.nix
deleted file mode 100644
index 173b609cf883..000000000000
--- a/pkgs/tools/security/badchars/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "badchars";
-  version = "0.5.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "cytopia";
-    repo = "badchars";
-    tag = version;
-    hash = "sha256-VWe3k34snEviBK7VBCDTWAu3YjZfh1gXHXjlnFlefJw=";
-  };
-
-  build-system = with python3.pkgs; [ setuptools ];
-
-  # no tests are available and it can't be imported (it's only a script, not a module)
-  doCheck = false;
-
-  passthru.updateScript = gitUpdater { };
-
-  meta = {
-    description = "HEX badchar generator for different programming languages";
-    longDescription = ''
-      A HEX bad char generator to instruct encoders such as shikata-ga-nai to
-      transform those to other chars.
-    '';
-    homepage = "https://github.com/cytopia/badchars";
-    changelog = "https://github.com/cytopia/badchars/releases/tag/${version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-    mainProgram = "badchars";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a73f126419bc..5d689244c9ad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1958,8 +1958,6 @@ with pkgs;
 
   babelfish = callPackage ../shells/fish/babelfish.nix { };
 
-  badchars = python3Packages.callPackage ../tools/security/badchars { };
-
   bat-extras = recurseIntoAttrs (callPackages ../tools/misc/bat-extras { });
 
   beauty-line-icon-theme = callPackage ../data/icons/beauty-line-icon-theme {
