From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tsm-client: fix symlink fixup
Date: Sun, 09 Feb 2025 19:38:52 +0000
Message-ID: <380705.patch.9d049880c02b@nixpkgs.nixlore.dev>
In-Reply-To: <380705@nixpkgs.nixlore.dev>
References: <380705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380705/commits/9d049880c02badb14c36c28246bbabb84ab0303a
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tsm-client` binary distribution apparently no longer
contains any absolut `/usr/....` symlinks.
On the other hand, there are some relative `..../opt/....`
symlinks that haven't been fixed by the current build recipe.
This fact got uncovered by the new `no-broken-symlinks`
hook in aa1405b6e792e6cb110c46a732ae53e445fc0eaf .

The commit at hand updates and shortens the symlink fixup
code such that it blanketly fixes all `...../opt/....` symlinks
by removing one `../` directory level for each target.
---
 pkgs/by-name/ts/tsm-client/package.nix | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ts/tsm-client/package.nix b/pkgs/by-name/ts/tsm-client/package.nix
index 4a0c20b02e3d..ff2d492613b9 100644
--- a/pkgs/by-name/ts/tsm-client/package.nix
+++ b/pkgs/by-name/ts/tsm-client/package.nix
@@ -131,22 +131,11 @@ let
       runHook postInstall
     '';
 
-    # fix relative symlinks after `/usr` was moved up one level,
-    # fix absolute symlinks pointing to `/opt`
+    # fix symlinks pointing to `..../opt/....`
     preFixup = ''
-      for link in $out/lib{,64}/* $out/bin/*
+      for link in $(find $out -type l -lname '*../opt*')
       do
-        target=$(readlink "$link")
-        if [ "$(cut -b -6 <<< "$target")" != "../../" ]
-        then
-          echo "cannot fix this symlink: $link -> $target"
-          exit 1
-        fi
-        ln --symbolic --force --no-target-directory "$out/$(cut -b 7- <<< "$target")" "$link"
-      done
-      for link in $(find $out -type l -lname '/opt/*')
-      do
-        ln --symbolic --force --no-target-directory "$out$(readlink "$link")" "$link"
+        ln --symbolic --force --no-target-directory "$(readlink "$link" | sed 's|../opt|opt|')" "$link"
       done
     '';
   });
