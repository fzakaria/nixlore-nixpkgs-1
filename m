From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos-rebuild-ng: move write version suffix logic to services.py
Date: Sun, 29 Jun 2025 10:56:13 +0000
Message-ID: <420960.patch.78907d48b2f3@nixpkgs.nixlore.dev>
In-Reply-To: <420960@nixpkgs.nixlore.dev>
References: <420960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420960/commits/78907d48b2f352cbf5a5cbe26cae74de8cbdff2c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 016cbd957e3d886d4d2b31ce99e261e1a83931c5)
---
 .../ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py |  8 +++-----
 .../ni/nixos-rebuild-ng/src/nixos_rebuild/services.py | 11 +++++++++--
 2 files changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index b348e911301a..f7980a8480d0 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -15,6 +15,7 @@ from .services import (
     list_generations,
     reexec,
     repl,
+    write_version_suffix,
 )
 from .utils import LogFormatter
 
@@ -315,10 +316,7 @@ def execute(argv: list[str]) -> None:
     flake = Flake.from_arg(args.flake, target_host)
 
     if can_run and not flake:
-        nixpkgs_path = nix.find_file("nixpkgs", build_flags)
-        rev = nix.get_nixpkgs_rev(nixpkgs_path)
-        if nixpkgs_path and rev:
-            (nixpkgs_path / ".version-suffix").write_text(rev)
+        write_version_suffix(build_flags)
 
     match action:
         case (
@@ -348,7 +346,7 @@ def execute(argv: list[str]) -> None:
             )
 
         case Action.EDIT:
-            edit(flake, flake_build_flags)
+            edit(flake=flake, flake_build_flags=flake_build_flags)
 
         case Action.DRY_RUN:
             raise AssertionError("DRY_RUN should be a DRY_BUILD alias")
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
index 668aac7fdc92..5261a453fc57 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
@@ -318,9 +318,9 @@ def build_and_activate_system(
     )
 
 
-def edit(flake: Flake | None, flake_flags: Args | None = None) -> None:
+def edit(flake: Flake | None, flake_build_flags: Args | None = None) -> None:
     if flake:
-        nix.edit_flake(flake, flake_flags)
+        nix.edit_flake(flake, flake_build_flags)
     else:
         nix.edit()
 
@@ -355,3 +355,10 @@ def repl(
         nix.repl_flake(flake, flake_build_flags)
     else:
         nix.repl(build_attr, build_flags)
+
+
+def write_version_suffix(build_flags: Args) -> None:
+    nixpkgs_path = nix.find_file("nixpkgs", build_flags)
+    rev = nix.get_nixpkgs_rev(nixpkgs_path)
+    if nixpkgs_path and rev:
+        (nixpkgs_path / ".version-suffix").write_text(rev)
