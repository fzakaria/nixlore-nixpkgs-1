From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos-rebuild-ng: move {repl,repl_flake} to services.py
Date: Sat, 28 Jun 2025 19:44:30 +0000
Message-ID: <420826.patch.ccade214e363@nixpkgs.nixlore.dev>
In-Reply-To: <420826@nixpkgs.nixlore.dev>
References: <420826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420826/commits/ccade214e363a53b2f93c6729175904811884b75
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nixos-rebuild-ng/src/nixos_rebuild/__init__.py | 14 ++++++++------
 .../nixos-rebuild-ng/src/nixos_rebuild/services.py | 12 ++++++++++++
 2 files changed, 20 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index f2a1fe8caade..0ee81740e732 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -9,7 +9,7 @@ from . import nix
 from .constants import EXECUTABLE, WITH_NIX_2_18, WITH_REEXEC, WITH_SHELL_FILES
 from .models import Action, BuildAttr, Flake, Profile
 from .process import Remote
-from .services import build_and_activate_system, list_generations, reexec
+from .services import build_and_activate_system, list_generations, reexec, repl
 from .utils import LogFormatter
 
 logger: Final = logging.getLogger(__name__)
@@ -348,13 +348,15 @@ def execute(argv: list[str]) -> None:
             raise AssertionError("DRY_RUN should be a DRY_BUILD alias")
 
         case Action.LIST_GENERATIONS:
-            list_generations(args, profile)
+            list_generations(args=args, profile=profile)
 
         case Action.REPL:
-            if flake:
-                nix.repl_flake(flake, flake_build_flags)
-            else:
-                nix.repl(build_attr, build_flags)
+            repl(
+                flake=flake,
+                build_attr=build_attr,
+                flake_build_flags=flake_build_flags,
+                build_flags=build_flags,
+            )
 
         case _:
             assert_never(action)
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
index 5c69254e27ce..f0e5c61d07f9 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
@@ -336,3 +336,15 @@ def list_generations(
             "current": "Current",
         }
         print(tabulate(generations, headers=headers))
+
+
+def repl(
+    flake: Flake | None,
+    build_attr: BuildAttr,
+    flake_build_flags: Args,
+    build_flags: Args,
+) -> None:
+    if flake:
+        nix.repl_flake(flake, flake_build_flags)
+    else:
+        nix.repl(build_attr, build_flags)
