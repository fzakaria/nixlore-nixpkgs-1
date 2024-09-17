From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] asciinema_2: migrate asciinema to by-name
Date: Tue, 17 Sep 2024 00:47:31 +0000
Message-ID: <342425.patch.ef4841ec0434@nixpkgs.nixlore.dev>
In-Reply-To: <342425@nixpkgs.nixlore.dev>
References: <342425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342425/commits/ef4841ec04349eb2b3df225a05915e79115b42b9
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because future asciinema_3 will be rewritten in Rust and will be
backwards-incompatible - tools like asciinema-automation will not work.
---
 pkgs/by-name/as/asciinema_2/package.nix | 36 +++++++++++++++++++++++++
 pkgs/tools/misc/asciinema/default.nix   | 36 -------------------------
 pkgs/top-level/all-packages.nix         |  2 +-
 3 files changed, 37 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/as/asciinema_2/package.nix
 delete mode 100644 pkgs/tools/misc/asciinema/default.nix

diff --git a/pkgs/by-name/as/asciinema_2/package.nix b/pkgs/by-name/as/asciinema_2/package.nix
new file mode 100644
index 000000000000..f84c93eb3faa
--- /dev/null
+++ b/pkgs/by-name/as/asciinema_2/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "asciinema";
+  version = "2.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "asciinema";
+    repo = "asciinema";
+    rev = "v${version}";
+    hash = "sha256-UegLwpJ+uc9cW3ozLQJsQBjIGD7+vzzwzQFRV5gmDmI=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  postPatch = ''
+    substituteInPlace tests/pty_test.py \
+      --replace-fail "python3" "${python3Packages.python.interpreter}"
+  '';
+
+  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
+
+  meta = {
+    description = "Terminal session recorder and the best companion of asciinema.org";
+    homepage = "https://asciinema.org/";
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = with lib.maintainers; [ ];
+    platforms = lib.platforms.all;
+    mainProgram = "asciinema";
+  };
+}
diff --git a/pkgs/tools/misc/asciinema/default.nix b/pkgs/tools/misc/asciinema/default.nix
deleted file mode 100644
index f84c93eb3faa..000000000000
--- a/pkgs/tools/misc/asciinema/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "asciinema";
-  version = "2.4.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "asciinema";
-    repo = "asciinema";
-    rev = "v${version}";
-    hash = "sha256-UegLwpJ+uc9cW3ozLQJsQBjIGD7+vzzwzQFRV5gmDmI=";
-  };
-
-  build-system = [ python3Packages.setuptools ];
-
-  postPatch = ''
-    substituteInPlace tests/pty_test.py \
-      --replace-fail "python3" "${python3Packages.python.interpreter}"
-  '';
-
-  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
-
-  meta = {
-    description = "Terminal session recorder and the best companion of asciinema.org";
-    homepage = "https://asciinema.org/";
-    license = with lib.licenses; [ gpl3Plus ];
-    maintainers = with lib.maintainers; [ ];
-    platforms = lib.platforms.all;
-    mainProgram = "asciinema";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index af9d9cbeaa72..b8f26e7ad9bb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3080,7 +3080,7 @@ with pkgs;
 
   ascii = callPackage ../tools/text/ascii { };
 
-  asciinema = callPackage ../tools/misc/asciinema { };
+  asciinema = asciinema_2;
 
   asciiquarium = callPackage ../applications/misc/asciiquarium { };
 
