From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] thefuck: move to by-name
Date: Tue, 09 Jul 2024 15:11:42 +0000
Message-ID: <325875.patch.c06f40871f0a@nixpkgs.nixlore.dev>
In-Reply-To: <325875@nixpkgs.nixlore.dev>
References: <325875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325875/commits/c06f40871f0ad14ee34cbd09bde743d0408d2fb5
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thefuck/package.nix | 41 +++++++++++++++++++++++++++
 pkgs/tools/misc/thefuck/default.nix | 44 -----------------------------
 pkgs/top-level/all-packages.nix     |  2 --
 3 files changed, 41 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/by-name/th/thefuck/package.nix
 delete mode 100644 pkgs/tools/misc/thefuck/default.nix

diff --git a/pkgs/by-name/th/thefuck/package.nix b/pkgs/by-name/th/thefuck/package.nix
new file mode 100644
index 000000000000..c38d91552f85
--- /dev/null
+++ b/pkgs/by-name/th/thefuck/package.nix
@@ -0,0 +1,41 @@
+{ lib, stdenv, fetchFromGitHub, python3Packages, go }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "thefuck";
+  version = "3.32";
+
+  src = fetchFromGitHub {
+    owner = "nvbn";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-bRCy95owBJaxoyCNQF6gEENoxCkmorhyKzZgU1dQN6I=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [ colorama decorator psutil pyte six ];
+
+  nativeCheckInputs = [ go ] ++ (with python3Packages; [ mock pytest7CheckHook pytest-mock ]);
+
+  disabledTests = lib.optionals stdenv.isDarwin [
+    "test_settings_defaults"
+    "test_from_file"
+    "test_from_env"
+    "test_settings_from_args"
+    "test_get_all_executables_exclude_paths"
+    "test_with_blank_cache"
+    "test_with_filled_cache"
+    "test_when_etag_changed"
+    "test_for_generic_shell"
+    "test_on_first_run"
+    "test_on_run_after_other_commands"
+    "test_when_cant_configure_automatically"
+    "test_when_already_configured"
+    "test_when_successfully_configured"
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/nvbn/thefuck";
+    description = "Magnificent app which corrects your previous console command";
+    license = licenses.mit;
+    maintainers = with maintainers; [ marcusramberg ];
+  };
+}
diff --git a/pkgs/tools/misc/thefuck/default.nix b/pkgs/tools/misc/thefuck/default.nix
deleted file mode 100644
index 48d4f395b047..000000000000
--- a/pkgs/tools/misc/thefuck/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, buildPythonApplication
-, colorama, decorator, psutil, pyte, six
-, go, mock, pytest7CheckHook, pytest-mock
-}:
-
-buildPythonApplication rec {
-  pname = "thefuck";
-  version = "3.32";
-
-  src = fetchFromGitHub {
-    owner = "nvbn";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-bRCy95owBJaxoyCNQF6gEENoxCkmorhyKzZgU1dQN6I=";
-  };
-
-  propagatedBuildInputs = [ colorama decorator psutil pyte six ];
-
-  nativeCheckInputs = [ go mock pytest7CheckHook pytest-mock ];
-
-  disabledTests = lib.optionals stdenv.isDarwin [
-    "test_settings_defaults"
-    "test_from_file"
-    "test_from_env"
-    "test_settings_from_args"
-    "test_get_all_executables_exclude_paths"
-    "test_with_blank_cache"
-    "test_with_filled_cache"
-    "test_when_etag_changed"
-    "test_for_generic_shell"
-    "test_on_first_run"
-    "test_on_run_after_other_commands"
-    "test_when_cant_configure_automatically"
-    "test_when_already_configured"
-    "test_when_successfully_configured"
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/nvbn/thefuck";
-    description = "Magnificent app which corrects your previous console command";
-    license = licenses.mit;
-    maintainers = with maintainers; [ marcusramberg ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e8e9560c9956..0d8d2f3775fa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13392,8 +13392,6 @@ with pkgs;
     themes = recurseIntoAttrs (getPackagesWithPrefix "theme");
   };
 
-  thefuck = python3Packages.callPackage ../tools/misc/thefuck { };
-
   theme-sh = callPackage ../tools/misc/theme-sh { };
 
   thiefmd = callPackage ../applications/editors/thiefmd { };
