From: "Taeer Bar-Yam" <taeer.bar-yam@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/20] fix vlans issue
Date: Tue, 16 Jan 2024 14:24:39 +0000
Message-ID: <281331.patch.dbeb9b0139ff@nixpkgs.nixlore.dev>
In-Reply-To: <281331@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331/commits/dbeb9b0139ff4307c11918130daf7a108512021d
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...nning-nixos-tests-interactively.section.md |  2 +-
 nixos/lib/test-driver/test_driver/__init__.py | 24 ++++++++++---------
 nixos/lib/test-driver/test_driver/driver.py   |  4 +---
 3 files changed, 15 insertions(+), 15 deletions(-)

diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
index be8217e2b928..5ccc117c92ad 100644
--- a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
+++ b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
@@ -128,7 +128,7 @@ first launched. Then `rebuild()` can be called without arguments.
 
 ```ShellSession
 $ build_cmd="nix-build . -A nixosTests.login.driverInteractive"
-$ $build_cmd
+$ eval $build_cmd
 $ ./result/bin/nixos-test-driver --rebuild-cmd $build_cmd 2>machine_output
 >>> start_all()
 [test edited in another window]
diff --git a/nixos/lib/test-driver/test_driver/__init__.py b/nixos/lib/test-driver/test_driver/__init__.py
index 76d7fa2bea76..78c60773ce72 100755
--- a/nixos/lib/test-driver/test_driver/__init__.py
+++ b/nixos/lib/test-driver/test_driver/__init__.py
@@ -19,13 +19,14 @@ class EnvDefault(argparse.Action):
     environment variable as the flags default value.
     """
 
-    def __init__(self, envvar, required=False, default=None, nargs=None, **kwargs):  # type: ignore
+    def __init__(self, envvar, required=False, default=None, nargs=None, type=None, **kwargs):  # type: ignore
+        type_fn = type if type else lambda x: x
         if not default and envvar:
             if envvar in os.environ:
                 if nargs is not None and (nargs.isdigit() or nargs in ["*", "+"]):
-                    default = os.environ[envvar].split()
+                    default = list(map(type_fn, os.environ[envvar].split()))
                 else:
-                    default = os.environ[envvar]
+                    default = type_fn(os.environ[envvar])
                 kwargs["help"] = (
                     kwargs["help"] + f" (default from environment: {default})"
                 )
@@ -80,6 +81,7 @@ def main() -> None:
         envvar="vlans",
         nargs="*",
         help="vlans to span by the driver",
+        type=int,
     )
     arg_parser.add_argument(
         "--global-timeout",
@@ -102,13 +104,6 @@ def main() -> None:
         help="Enable JunitXML report generation to the given path",
         type=Path,
     )
-    arg_parser.add_argument(
-        "--testscript",
-        action=EnvDefault,
-        envvar="testScript",
-        help="the test script to run",
-        type=Path,
-    )
     arg_parser.add_argument(
         "--rebuild-cmd",
         action=EnvDefault,
@@ -122,6 +117,13 @@ def main() -> None:
         # For internal use. Don't print help text.
         help=argparse.SUPPRESS,
     )
+    arg_parser.add_argument(
+        "testscript",
+        action=EnvDefault,
+        envvar="testScript",
+        help="the test script to run",
+        type=Path,
+    )
 
     args = arg_parser.parse_args()
 
@@ -146,7 +148,7 @@ def main() -> None:
     if not args.keep_vm_state:
         logger.info("Machine state will be reset. To keep it, pass --keep-vm-state")
 
-    if args.rebuild_cmd and args.interactive:
+    if args.rebuild_cmd and not args.interactive:
         logger.warning("--rebuild-cmd is not useful outside of interactive mode")
 
     with Driver(
diff --git a/nixos/lib/test-driver/test_driver/driver.py b/nixos/lib/test-driver/test_driver/driver.py
index 017a99c9e21e..3afb51a8bb2b 100644
--- a/nixos/lib/test-driver/test_driver/driver.py
+++ b/nixos/lib/test-driver/test_driver/driver.py
@@ -140,8 +140,7 @@ class Driver:
 
         with self.logger.nested("updating machines"):
             start_cmds = [
-                NixStartScript(start_script)
-                for start_script in start_scripts.split(" ")
+                NixStartScript(start_script) for start_script in start_scripts.split()
             ]
             names = [start_cmd.machine_name for start_cmd in start_cmds]
 
@@ -201,7 +200,6 @@ class Driver:
                         f"{start_cmd.machine_name} has multiple instances. This shouldn't be possible, but either way it's now ambiguous which to update."
                     )
 
-        # XXX: something's going wrong here
         with self.logger.nested("updating vlans"):
             nrs = list(set([int(vlan) for vlan in vlans_str.split(" ")]))
             to_del = []
