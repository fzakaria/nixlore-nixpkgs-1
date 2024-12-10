From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] nixos-rebuild-ng: make build-time flags globals
Date: Tue, 10 Dec 2024 13:32:10 +0000
Message-ID: <363922.patch.14ab7a484d2c@nixpkgs.nixlore.dev>
In-Reply-To: <363922@nixpkgs.nixlore.dev>
References: <363922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363922/commits/14ab7a484d2c044d344aa2a41072e34f531515e8
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/nixos_rebuild/__init__.py               | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index 057be3017a63..49ba193a03ad 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -16,6 +16,12 @@ from .utils import Args, LogFormatter
 logger = logging.getLogger()
 logger.setLevel(logging.INFO)
 
+# Build-time flags
+# Strings to avoid breaking standalone (e.g.: `python -m nixos_rebuild`) usage
+EXECUTABLE = "@executable@"
+WITH_REEXEC = "@withReexec@"
+WITH_SHELL_FILES = "@withShellFiles@"
+
 
 def get_parser() -> tuple[argparse.ArgumentParser, dict[str, argparse.ArgumentParser]]:
     common_flags = argparse.ArgumentParser(add_help=False)
@@ -181,8 +187,8 @@ def parse_args(
     }
 
     if args.help or args.action is None:
-        if "@withShellFiles@" == "true":  # type: ignore
-            r = run(["man", "8", "@executable@"], check=False)
+        if WITH_SHELL_FILES == "true":
+            r = run(["man", "8", EXECUTABLE], check=False)
             parser.exit(r.returncode)
         else:
             parser.print_help()
@@ -260,10 +266,9 @@ def reexec(
         logger.warning("could not find a newer version of nixos-rebuild")
 
     if drv:
-        new = drv / "bin/@executable@"
+        new = drv / f"bin/{EXECUTABLE}"
         current = Path(argv[0])
-        # Disable re-exec during development
-        if current.name != "__main__.py" and new != current:
+        if new != current:
             logging.debug(
                 "detected newer version of script, re-exec'ing, current=%s, new=%s",
                 argv[0],
@@ -298,7 +303,7 @@ def execute(argv: list[str]) -> None:
     # Re-exec to a newer version of the script before building to ensure we get
     # the latest fixes
     if (
-        "@withReexec@" == "true"  # type: ignore
+        WITH_REEXEC == "true"
         and can_run
         and not args.fast
         and not os.environ.get("_NIXOS_REBUILD_REEXEC")
