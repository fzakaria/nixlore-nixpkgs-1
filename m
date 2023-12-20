From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] php.extensions.sqlite3: Fix build
Date: Wed, 20 Dec 2023 11:12:10 +0000
Message-ID: <275620.patch.40de2596a8e8@nixpkgs.nixlore.dev>
In-Reply-To: <275620@nixpkgs.nixlore.dev>
References: <275620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275620/commits/40de2596a8e8c30668922f196621e3aaba4afee7
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch is part of 8.1.27 and 8.2.14.

Reverts d1c585a7908737ea6cb8755c54693bdea13194f6
---
 pkgs/top-level/php-packages.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index d073516751e5..c3219a5abca4 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -612,18 +612,6 @@ lib.makeScope pkgs.newScope (self: with self; {
           # - https://www.sqlite.org/forum/forumpost/abbb95376ec6cd5f
           patches = lib.optionals (stdenv.isi686 && stdenv.isLinux) [
             ../development/interpreters/php/skip-sqlite3_bind_bug68849.phpt.patch
-          ] ++ lib.optionals (!(lib.versionAtLeast php.version "8.3")) [
-            # Fix failing "sqlite3_defensive.phpt" test caused by
-            # sqlite-3.44.0 compatibility:
-            #   https://github.com/NixOS/nixpkgs/pull/264927#issuecomment-1830827387
-            # The patch is already backported to php-8.3.0. Older versions are pending
-            # the backport.
-            (fetchpatch {
-              name = "sqlite-3.44.0.patch";
-              url = "https://github.com/php/php-src/commit/2a4775d6a73e9f6d4fc8e7df6f052aa18790a8e9.patch";
-              hash = "sha256-2VNfURGZmIEXtoLxOLX5wec9mqNGEWPY3ofCMw4E7S0=";
-              excludes = [ "NEWS" ];
-            })
           ];
         }
         { name = "sysvmsg"; }
