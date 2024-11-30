From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild-ng: don't repeat the keep_going argument
Date: Sat, 30 Nov 2024 03:14:47 +0000
Message-ID: <360287.patch.ad356675a803@nixpkgs.nixlore.dev>
In-Reply-To: <360287@nixpkgs.nixlore.dev>
References: <360287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360287/commits/ad356675a803934c0bd3d0bf749b43bde061ac17
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is already provided by common_args, and repeating it leads to a
runtime error.
---
 .../by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index 2aead64c5465..25519dac6240 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -238,7 +238,6 @@ def execute(argv: list[str]) -> None:
                 path_to_config = nix.nixos_build_flake(
                     "toplevel",
                     flake,
-                    keep_going=True,
                     dry_run=dry_run,
                     **flake_build_flags,
                 )
@@ -247,7 +246,6 @@ def execute(argv: list[str]) -> None:
                     "system",
                     args.attr,
                     args.file,
-                    keep_going=True,
                     dry_run=dry_run,
                     **build_flags,
                 )
@@ -266,7 +264,6 @@ def execute(argv: list[str]) -> None:
                 path_to_config = nix.nixos_build_flake(
                     attr,
                     flake,
-                    keep_going=True,
                     **flake_build_flags,
                 )
             else:
@@ -274,7 +271,6 @@ def execute(argv: list[str]) -> None:
                     attr,
                     args.attr,
                     args.file,
-                    keep_going=True,
                     **build_flags,
                 )
             vm_path = next(path_to_config.glob("bin/run-*-vm"), "./result/bin/run-*-vm")
