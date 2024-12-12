From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] nixos-rebuild-ng: support --target-host for build-vm/build-vm-with-bootloader
Date: Thu, 12 Dec 2024 19:41:12 +0000
Message-ID: <364698.patch.11bbfac1c9f2@nixpkgs.nixlore.dev>
In-Reply-To: <364698@nixpkgs.nixlore.dev>
References: <364698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364698/commits/11bbfac1c9f27310afc56114d145cfc53b57335e
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-rebuild-ng/README.md    |  5 ---
 .../src/nixos_rebuild/__init__.py             | 34 +++++++++----------
 2 files changed, 17 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/README.md b/pkgs/by-name/ni/nixos-rebuild-ng/README.md
index f6aa75a12b35..52df11d42400 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/README.md
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/README.md
@@ -136,11 +136,6 @@ not possible to fix, please open an issue and we can discuss a solution.
   machine. `nixos-rebuild` silently ignored those flags, so this
   [may cause some issues](https://github.com/NixOS/nixpkgs/pull/363922) for
   wrappers
-- For now we are not supporting `build-vm` or `build-vm-with-bootloader` with
-  `--build-host` anymore. Support for this should be easy to add if you have
-  a use case, the only reason is that this is not supported is because in the
-  original the result would not be symlinked in the current directory, making
-  it kind useless (unless you looked at the result in `/nix/store`)
 
 ## Caveats
 
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index dec1a5a252d9..d24b1a8afa71 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -240,6 +240,8 @@ def parse_args(
         Action.BUILD.value,
         Action.DRY_BUILD.value,
         Action.DRY_ACTIVATE.value,
+        Action.BUILD_VM.value,
+        Action.BUILD_VM_WITH_BOOTLOADER.value,
     ):
         parser.error(
             f"--target-host/--build-host is not supported with '{args.action}'"
@@ -337,13 +339,21 @@ def execute(argv: list[str]) -> None:
             | Action.BUILD
             | Action.DRY_BUILD
             | Action.DRY_ACTIVATE
+            | Action.BUILD_VM
+            | Action.BUILD_VM_WITH_BOOTLOADER
         ):
             logger.info("building the system configuration...")
 
-            attr = "config.system.build.toplevel"
             dry_run = action == Action.DRY_BUILD
             no_link = action in (Action.SWITCH, Action.BOOT)
             rollback = bool(args.rollback)
+            match action:
+                case Action.BUILD_VM:
+                    attr = "config.system.build.vm"
+                case Action.BUILD_VM_WITH_BOOTLOADER:
+                    attr = "config.system.build.vmWithBootLoader"
+                case _:
+                    attr = "config.system.build.toplevel"
 
             match (action, rollback, build_host, flake):
                 case (Action.SWITCH | Action.BOOT, True, _, _):
@@ -413,6 +423,7 @@ def execute(argv: list[str]) -> None:
                         target_host=target_host,
                         sudo=args.sudo,
                     )
+
             if action in (Action.SWITCH, Action.BOOT, Action.TEST, Action.DRY_ACTIVATE):
                 nix.switch_to_configuration(
                     path_to_config,
@@ -422,23 +433,12 @@ def execute(argv: list[str]) -> None:
                     specialisation=args.specialisation,
                     install_bootloader=args.install_bootloader,
                 )
-        case Action.BUILD_VM | Action.BUILD_VM_WITH_BOOTLOADER:
-            logger.info("building the system configuration...")
-            attr = "vm" if action == Action.BUILD_VM else "vmWithBootLoader"
-            if flake:
-                path_to_config = nix.build_flake(
-                    f"config.system.build.{attr}",
-                    flake,
-                    **flake_build_flags,
-                )
-            else:
-                path_to_config = nix.build(
-                    f"config.system.build.{attr}",
-                    build_attr,
-                    **build_flags,
+            elif action in (Action.BUILD_VM, Action.BUILD_VM_WITH_BOOTLOADER):
+                # If you get `not-found`, please open an issue
+                vm_path = next(path_to_config.glob("bin/run-*-vm"), "not-found")
+                print(
+                    f"Done. The virtual machine can be started by running '{vm_path}'"
                 )
-            vm_path = next(path_to_config.glob("bin/run-*-vm"), "./result/bin/run-*-vm")
-            print(f"Done. The virtual machine can be started by running '{vm_path}'")
         case Action.EDIT:
             nix.edit(flake, **flake_build_flags)
         case Action.DRY_RUN:
