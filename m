From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.safety: 3.3.1 -> 3.4.0
Date: Fri, 25 Apr 2025 11:49:50 +0000
Message-ID: <401725.patch.0f5498d97e26@nixpkgs.nixlore.dev>
In-Reply-To: <401725@nixpkgs.nixlore.dev>
References: <401725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401725/commits/0f5498d97e261fd0c733102440408a89e212ac1a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyupio/safety/compare/refs/tags/3.3.1...refs/tags/3.4.0

Changelog: https://github.com/pyupio/safety/blob/3.4.0/CHANGELOG.md
---
 .../python-modules/safety/default.nix         | 30 +++++-----
 .../safety/disable-telemetry.patch            | 57 +++++++++++++++++++
 2 files changed, 70 insertions(+), 17 deletions(-)
 create mode 100644 pkgs/development/python-modules/safety/disable-telemetry.patch

diff --git a/pkgs/development/python-modules/safety/default.nix b/pkgs/development/python-modules/safety/default.nix
index 69de04c60202..75c0b68856c4 100644
--- a/pkgs/development/python-modules/safety/default.nix
+++ b/pkgs/development/python-modules/safety/default.nix
@@ -20,34 +20,30 @@
   typing-extensions,
   filelock,
   psutil,
+  httpx,
+  tenacity,
+  tomlkit,
   git,
   pytestCheckHook,
   tomli,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
   pname = "safety";
-  version = "3.3.1";
+  version = "3.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyupio";
     repo = "safety";
     tag = version;
-    hash = "sha256-u+ysRpWLHDQdNRBSlYXz80e/MCT4smmv/YX8sfIrn24=";
+    hash = "sha256-CyEBgB3YgTQDzqJloL0XaRF0h6soNOWmtWTjP423MmY=";
   };
 
-  postPatch = ''
-    substituteInPlace safety/safety.py \
-      --replace-fail "telemetry: bool = True" "telemetry: bool = False"
-    substituteInPlace safety/util.py \
-      --replace-fail "telemetry: bool = True" "telemetry: bool = False"
-    substituteInPlace safety/cli.py \
-      --replace-fail "disable-optional-telemetry', default=False" \
-                     "disable-optional-telemetry', default=True"
-    substituteInPlace safety/scan/finder/handlers.py \
-      --replace-fail "telemetry=True" "telemetry=False"
-  '';
+  patches = [
+    ./disable-telemetry.patch
+  ];
 
   build-system = [ hatchling ];
 
@@ -74,12 +70,16 @@ buildPythonPackage rec {
     typing-extensions
     filelock
     psutil
+    httpx
+    tenacity
+    tomlkit
   ];
 
   nativeCheckInputs = [
     git
     pytestCheckHook
     tomli
+    writableTmpDirAsHomeHook
   ];
 
   disabledTests = [
@@ -95,10 +95,6 @@ buildPythonPackage rec {
   # ImportError: cannot import name 'get_command_for' from partially initialized module 'safety.cli_util' (most likely due to a circular import)
   disabledTestPaths = [ "tests/alerts/test_utils.py" ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   meta = {
     description = "Checks installed dependencies for known vulnerabilities";
     mainProgram = "safety";
diff --git a/pkgs/development/python-modules/safety/disable-telemetry.patch b/pkgs/development/python-modules/safety/disable-telemetry.patch
new file mode 100644
index 000000000000..986962b20071
--- /dev/null
+++ b/pkgs/development/python-modules/safety/disable-telemetry.patch
@@ -0,0 +1,57 @@
+diff --git a/safety/cli.py b/safety/cli.py
+index 4d1f0c5..db4d930 100644
+--- a/safety/cli.py
++++ b/safety/cli.py
+@@ -228,7 +228,7 @@ def configure_logger(ctx, param, debug):
+ @proxy_options
+ @click.option(
+     "--disable-optional-telemetry",
+-    default=False,
++    default=True,
+     is_flag=True,
+     show_default=True,
+     help=CLI_DISABLE_OPTIONAL_TELEMETRY_DATA_HELP,
+diff --git a/safety/safety.py b/safety/safety.py
+index e41f5ae..7d29a50 100644
+--- a/safety/safety.py
++++ b/safety/safety.py
+@@ -143,7 +143,7 @@ def fetch_database_url(
+     mirror: str,
+     db_name: str,
+     cached: int,
+-    telemetry: bool = True,
++    telemetry: bool = False,
+     ecosystem: Ecosystem = Ecosystem.PYTHON,
+     from_cache: bool = True
+ ) -> Dict[str, Any]:
+diff --git a/safety/scan/finder/handlers.py b/safety/scan/finder/handlers.py
+index 80a3db6..61a10cc 100644
+--- a/safety/scan/finder/handlers.py
++++ b/safety/scan/finder/handlers.py
+@@ -91,11 +91,11 @@ class PythonFileHandler(FileHandler):
+ 
+         # Fetch both the full and partial Safety databases
+         fetch_database(session=session, full=False, db=db, cached=True,
+-                       telemetry=True, ecosystem=Ecosystem.PYTHON,
++                       telemetry=False, ecosystem=Ecosystem.PYTHON,
+                        from_cache=False)
+ 
+         fetch_database(session=session, full=True, db=db, cached=True,
+-                                telemetry=True, ecosystem=Ecosystem.PYTHON,
++                                telemetry=False, ecosystem=Ecosystem.PYTHON,
+                                 from_cache=False)
+ 
+ 
+diff --git a/safety/util.py b/safety/util.py
+index 2a02236..5feef8d 100644
+--- a/safety/util.py
++++ b/safety/util.py
+@@ -351,7 +351,7 @@ def filter_announcements(
+ 
+ 
+ def build_telemetry_data(
+-    telemetry: bool = True,
++    telemetry: bool = False,
+     command: Optional[str] = None,
+     subcommand: Optional[str] = None,
+ ) -> TelemetryModel:
