From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/23] nixos-rebuild-ng: split parser_args in get_parser
Date: Mon, 25 Nov 2024 20:10:03 +0000
Message-ID: <359097.patch.088785adf843@nixpkgs.nixlore.dev>
In-Reply-To: <359097@nixpkgs.nixlore.dev>
References: <359097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359097/commits/088785adf843622e9beb60a8e4548e36c15111f7
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/nixos_rebuild/__init__.py             | 22 ++++++++++---------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index 5ad716c03f6f..d8a0fb4d97d1 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -29,7 +29,7 @@ from .utils import flags_to_dict, info
 VERBOSE = 0
 
 
-def parse_args(argv: list[str]) -> argparse.Namespace:
+def get_parser() -> argparse.ArgumentParser:
     parser = argparse.ArgumentParser(
         prog="nixos-rebuild",
         description="Reconfigure a NixOS machine",
@@ -92,8 +92,16 @@ def parse_args(argv: list[str]) -> argparse.Namespace:
     copy_group = parser.add_argument_group("nix-copy-closure flags")
     copy_group.add_argument("--use-substitutes", "-s", action="store_true")
 
+    return parser
+
+
+def parse_args(argv: list[str]) -> argparse.Namespace:
+    parser = get_parser()
     args = parser.parse_args(argv[1:])
 
+    def parser_warn(msg):
+        info(f"{parser.prog}: warning: {msg}")
+
     global VERBOSE
     # This flag affects both nix and this script
     VERBOSE = args.verbose
@@ -107,23 +115,17 @@ def parse_args(argv: list[str]) -> argparse.Namespace:
 
     # TODO: use deprecated=True in Python >=3.13
     if args.install_grub:
-        info(
-            f"{parser.prog}: warning: --install-grub deprecated, use --install-bootloader instead"
-        )
+        parser_warn("--install-grub deprecated, use --install-bootloader instead")
         args.install_bootloader = True
 
     # TODO: use deprecated=True in Python >=3.13
     if args.use_remote_sudo:
-        info(
-            f"{parser.prog}: warning: --use-remote-sudo deprecated, use --sudo instead"
-        )
+        parser_warn("--use-remote-sudo deprecated, use --sudo instead")
         args.sudo = True
 
     # TODO: use deprecated=True in Python >=3.13
     if args.no_ssh_tty:
-        info(
-            f"{parser.prog}: warning: --no-ssh-tty deprecated, SSH's pseudo-TTY is never used anymore"
-        )
+        parser_warn("--no-ssh-tty deprecated, SSH's pseudo-TTY is never used anymore")
 
     if args.action == Action.EDIT.value and (args.file or args.attr):
         parser.error("--file and --attr are not supported with 'edit'")
