From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] nixos-rebuild-ng: tweak reexec warning message
Date: Mon, 16 Dec 2024 12:55:36 +0000
Message-ID: <365592.patch.c2dc57aec415@nixpkgs.nixlore.dev>
In-Reply-To: <365592@nixpkgs.nixlore.dev>
References: <365592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365592/commits/c2dc57aec41513ffe106f2b5bf9dd1b880f197fa
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index f99dadd1d319..8727f77df96a 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -275,7 +275,7 @@ def reexec(
             build_attr = BuildAttr.from_arg(args.attr, args.file)
             drv = nix.build(attr, build_attr, **build_flags, no_out_link=True)
     except CalledProcessError:
-        logger.warning("could not find a newer version of nixos-rebuild")
+        logger.warning("could not build a newer version of nixos-rebuild")
 
     if drv:
         new = drv / f"bin/{EXECUTABLE}"
