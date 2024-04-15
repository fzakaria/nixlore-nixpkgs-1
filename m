From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] iredis: migrate to by-name
Date: Mon, 15 Apr 2024 13:37:42 +0000
Message-ID: <304279.patch.5b07b1005bde@nixpkgs.nixlore.dev>
In-Reply-To: <304279@nixpkgs.nixlore.dev>
References: <304279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304279/commits/5b07b1005bde41926e4645645fb3302a733ccbfc
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/iredis/package.nix  | 67 +++++++++++++++++++++++++++++
 pkgs/tools/admin/iredis/default.nix | 67 -----------------------------
 pkgs/top-level/all-packages.nix     |  2 -
 3 files changed, 67 insertions(+), 69 deletions(-)
 create mode 100644 pkgs/by-name/ir/iredis/package.nix
 delete mode 100644 pkgs/tools/admin/iredis/default.nix

diff --git a/pkgs/by-name/ir/iredis/package.nix b/pkgs/by-name/ir/iredis/package.nix
new file mode 100644
index 000000000000..2c57aa166978
--- /dev/null
+++ b/pkgs/by-name/ir/iredis/package.nix
@@ -0,0 +1,67 @@
+{ lib
+, stdenv
+, python3
+, fetchFromGitHub
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "iredis";
+  version = "1.14.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "laixintao";
+    repo = "iredis";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-ojS2wtxggZPp73n9SjPRAzBlnF1ScK/pNVGvAYKmQ5Y=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'wcwidth = "0.1.9"' 'wcwidth = "*"'
+  '';
+
+  nativeBuildInputs = with python3.pkgs; [
+    poetry-core
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    pygments
+    click
+    configobj
+    mistune
+    packaging
+    pendulum
+    prompt-toolkit
+    redis
+    wcwidth
+  ];
+
+  nativeCheckInputs = with python3.pkgs; [
+    pytestCheckHook
+    pexpect
+  ];
+
+  pytestFlagsArray = [
+    # Fails on sandbox
+    "--ignore=tests/unittests/test_client.py"
+    "--deselect=tests/unittests/test_render_functions.py::test_render_unixtime_config_raw"
+    "--deselect=tests/unittests/test_render_functions.py::test_render_time"
+    # Only execute unittests, because cli tests require a running Redis
+    "tests/unittests/"
+  ] ++ lib.optionals stdenv.isDarwin [
+    # Flaky test
+    "--deselect=tests/unittests/test_utils.py::test_timer"
+  ];
+
+  pythonImportsCheck = [ "iredis" ];
+
+  meta = with lib; {
+    description = "A Terminal Client for Redis with AutoCompletion and Syntax Highlighting";
+    changelog = "https://github.com/laixintao/iredis/raw/${src.rev}/CHANGELOG.md";
+    homepage = "https://iredis.io/";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ marsam ];
+    mainProgram = "iredis";
+  };
+}
diff --git a/pkgs/tools/admin/iredis/default.nix b/pkgs/tools/admin/iredis/default.nix
deleted file mode 100644
index 2c57aa166978..000000000000
--- a/pkgs/tools/admin/iredis/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{ lib
-, stdenv
-, python3
-, fetchFromGitHub
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "iredis";
-  version = "1.14.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "laixintao";
-    repo = "iredis";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-ojS2wtxggZPp73n9SjPRAzBlnF1ScK/pNVGvAYKmQ5Y=";
-  };
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'wcwidth = "0.1.9"' 'wcwidth = "*"'
-  '';
-
-  nativeBuildInputs = with python3.pkgs; [
-    poetry-core
-  ];
-
-  propagatedBuildInputs = with python3.pkgs; [
-    pygments
-    click
-    configobj
-    mistune
-    packaging
-    pendulum
-    prompt-toolkit
-    redis
-    wcwidth
-  ];
-
-  nativeCheckInputs = with python3.pkgs; [
-    pytestCheckHook
-    pexpect
-  ];
-
-  pytestFlagsArray = [
-    # Fails on sandbox
-    "--ignore=tests/unittests/test_client.py"
-    "--deselect=tests/unittests/test_render_functions.py::test_render_unixtime_config_raw"
-    "--deselect=tests/unittests/test_render_functions.py::test_render_time"
-    # Only execute unittests, because cli tests require a running Redis
-    "tests/unittests/"
-  ] ++ lib.optionals stdenv.isDarwin [
-    # Flaky test
-    "--deselect=tests/unittests/test_utils.py::test_timer"
-  ];
-
-  pythonImportsCheck = [ "iredis" ];
-
-  meta = with lib; {
-    description = "A Terminal Client for Redis with AutoCompletion and Syntax Highlighting";
-    changelog = "https://github.com/laixintao/iredis/raw/${src.rev}/CHANGELOG.md";
-    homepage = "https://iredis.io/";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ marsam ];
-    mainProgram = "iredis";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cc561f15417a..f74071049959 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10231,8 +10231,6 @@ with pkgs;
 
   ktailctl = kdePackages.callPackage ../applications/networking/ktailctl {};
 
-  iredis = callPackage ../tools/admin/iredis { };
-
   ispell = callPackage ../tools/text/ispell { };
 
   iodash = callPackage ../development/libraries/iodash { };
