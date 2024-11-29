From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/41] nixos-rebuild-ng: add --build-host/--target-host to TEST/BUILD/DRY_BUILD/DRY_ACTIVATE
Date: Fri, 29 Nov 2024 20:14:18 +0000
Message-ID: <360215.patch.4431a47fcb4a@nixpkgs.nixlore.dev>
In-Reply-To: <360215@nixpkgs.nixlore.dev>
References: <360215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360215/commits/4431a47fcb4a2a97cc40e5e5e931a1d06fd2d08f
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/nixos_rebuild/__init__.py             | 60 ++++++++++++++-----
 1 file changed, 45 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index 3371424ea214..25f6889314ad 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -150,6 +150,10 @@ def parse_args(
     if (args.target_host or args.build_host) and args.action not in (
         Action.SWITCH.value,
         Action.BOOT.value,
+        Action.TEST.value,
+        Action.BUILD.value,
+        Action.DRY_BUILD.value,
+        Action.DRY_ACTIVATE.value,
     ):
         parser.error(
             f"--target-host/--build-host is not supported with '{args.action}'"
@@ -318,27 +322,53 @@ def execute(argv: list[str]) -> None:
                 else:
                     raise NRError("could not find previous generation")
             elif flake:
-                path_to_config = nix.build_flake(
-                    attr,
-                    flake,
-                    dry_run=dry_run,
-                    **flake_build_flags,
-                )
+                if build_host:
+                    path_to_config = nix.remote_build_flake(
+                        attr,
+                        flake,
+                        build_host,
+                        flake_build_flags=flake_build_flags,
+                        copy_flags=copy_flags,
+                        build_flags=build_flags,
+                    )
+                else:
+                    path_to_config = nix.build_flake(
+                        attr,
+                        flake,
+                        dry_run=dry_run,
+                        **flake_build_flags,
+                    )
             else:
-                path_to_config = nix.build(
-                    attr,
-                    build_attr,
-                    dry_run=dry_run,
-                    **build_flags,
-                )
-            # If we are rolling back, the generation that we roll back to, should already be present on the remote
+                if build_host:
+                    path_to_config = nix.remote_build(
+                        attr,
+                        build_attr,
+                        build_host,
+                        instantiate_flags=common_flags,
+                        copy_flags=copy_flags,
+                        build_flags=build_flags,
+                    )
+                else:
+                    path_to_config = nix.build(
+                        attr,
+                        build_attr,
+                        dry_run=dry_run,
+                        **build_flags,
+                    )
+            # If we are rolling back, the generation that we roll back to,
+            # should already be present on the remote
             if not args.rollback:
-                nix.copy_closure(path_to_config, target_host, **copy_flags)
+                nix.copy_closure(
+                    path_to_config,
+                    to_host=target_host,
+                    from_host=build_host,
+                    **copy_flags,
+                )
             if action in (Action.TEST, Action.DRY_ACTIVATE):
                 nix.switch_to_configuration(
                     path_to_config,
                     action,
-                    target_host=None,
+                    target_host=target_host,
                     sudo=args.sudo,
                     specialisation=args.specialisation,
                 )
