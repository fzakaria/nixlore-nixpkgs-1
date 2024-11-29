From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/41] nixos-rebuild-ng: make sure to copy the new closure when doing test or build
Date: Fri, 29 Nov 2024 20:14:17 +0000
Message-ID: <360215.patch.a61aede3688d@nixpkgs.nixlore.dev>
In-Reply-To: <360215@nixpkgs.nixlore.dev>
References: <360215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360215/commits/a61aede3688d97cd8dd47f311c7e898cc006d8f7
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index 92394197110a..3371424ea214 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -331,6 +331,9 @@ def execute(argv: list[str]) -> None:
                     dry_run=dry_run,
                     **build_flags,
                 )
+            # If we are rolling back, the generation that we roll back to, should already be present on the remote
+            if not args.rollback:
+                nix.copy_closure(path_to_config, target_host, **copy_flags)
             if action in (Action.TEST, Action.DRY_ACTIVATE):
                 nix.switch_to_configuration(
                     path_to_config,
