From: "Rhys-T" <108157737+Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] noBrokenSymlinks: fix tests on Linux
Date: Sun, 09 Feb 2025 17:45:44 +0000
Message-ID: <380683.patch.43178a462f0f@nixpkgs.nixlore.dev>
In-Reply-To: <380683@nixpkgs.nixlore.dev>
References: <380683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380683/commits/43178a462f0fe723c1d7b074abc8e63820b6fde0
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mkUnreadableSymlink` was exiting before the hook could print its
messages, meaning that the combined 'broken' test wasn't getting the
symlink counts.
---
 pkgs/test/stdenv/no-broken-symlinks.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/test/stdenv/no-broken-symlinks.nix b/pkgs/test/stdenv/no-broken-symlinks.nix
index 344f8b5afc1d..5ef7a75e7774 100644
--- a/pkgs/test/stdenv/no-broken-symlinks.nix
+++ b/pkgs/test/stdenv/no-broken-symlinks.nix
@@ -29,7 +29,10 @@ let
     )
     if readlink "$out/unreadable-symlink" >/dev/null 2>&1; then
       nixErrorLog "symlink permissions not supported"
-      ${optionalString failIfUnsupported "exit 1"}
+      ${optionalString failIfUnsupported
+        # Postpone the failure until after no-broken-symlinks.sh has a chance to print its messages
+        "postFixupHooks+=('exit 1')"
+      }
     fi
   '';
 
