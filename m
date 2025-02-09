From: "Rhys-T" <108157737+Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] noBrokenSymlinks: use umask instead of chmod to make unreadable symlinks
Date: Sun, 09 Feb 2025 17:45:43 +0000
Message-ID: <380683.patch.1a9fd7866b78@nixpkgs.nixlore.dev>
In-Reply-To: <380683@nixpkgs.nixlore.dev>
References: <380683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380683/commits/1a9fd7866b789ef99e4f4ac353e4da6bfe740aa3
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stage2 stdenv uses Coreutils 9.4, which doesn't have `chmod -h` yet.
---
 pkgs/test/stdenv/no-broken-symlinks.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/test/stdenv/no-broken-symlinks.nix b/pkgs/test/stdenv/no-broken-symlinks.nix
index 88777008c5cc..344f8b5afc1d 100644
--- a/pkgs/test/stdenv/no-broken-symlinks.nix
+++ b/pkgs/test/stdenv/no-broken-symlinks.nix
@@ -23,8 +23,10 @@ let
   # 'pass', to make sure the tests work properly for both kinds of platform.
   mkUnreadableSymlink = absolute: failIfUnsupported: ''
     touch "$out/unreadable-symlink-target"
-    ln -s${optionalString (!absolute) "r"} "$out/unreadable-symlink-target" "$out/unreadable-symlink"
-    chmod -h ugo-rwx "$out/unreadable-symlink"
+    (
+      umask 777
+      ln -s${optionalString (!absolute) "r"} "$out/unreadable-symlink-target" "$out/unreadable-symlink"
+    )
     if readlink "$out/unreadable-symlink" >/dev/null 2>&1; then
       nixErrorLog "symlink permissions not supported"
       ${optionalString failIfUnsupported "exit 1"}
