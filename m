From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild-ng: make sure to copy the new closure when doing test or build
Date: Sat, 30 Nov 2024 16:58:05 +0000
Message-ID: <360491.patch.37d04dcaa06f@nixpkgs.nixlore.dev>
In-Reply-To: <360491@nixpkgs.nixlore.dev>
References: <360491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360491/commits/37d04dcaa06fb671a613c6cd982e5fb39a0652fa
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index 25519dac6240..4957892118c9 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -249,6 +249,9 @@ def execute(argv: list[str]) -> None:
                     dry_run=dry_run,
                     **build_flags,
                 )
+            # If we are rolling back, the generation that we roll back to, should already be present on the remote
+            if not args.rollback:
+                nix.copy_closure(path_to_config, target_host, **copy_flags)
             if action in (Action.TEST, Action.DRY_ACTIVATE):
                 nix.switch_to_configuration(
                     path_to_config,
