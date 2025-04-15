From: "rowan amber-jones" <roarch@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] add test for --stdin-from-command
Date: Tue, 15 Apr 2025 13:49:48 +0000
Message-ID: <398871.patch.91faec52f50c@nixpkgs.nixlore.dev>
In-Reply-To: <398871@nixpkgs.nixlore.dev>
References: <398871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398871/commits/91faec52f50c47b4d0431fac404dab0a9c67794c
X-GitHub-Login: mushrowan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/restic.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/restic.nix b/nixos/tests/restic.nix
index 44e405fe4852..5426e8a71ea9 100644
--- a/nixos/tests/restic.nix
+++ b/nixos/tests/restic.nix
@@ -1,5 +1,4 @@
 { pkgs, ... }:
-
 let
   remoteRepository = "/root/restic-backup";
   remoteFromFileRepository = "/root/restic-backup-from-file";
@@ -39,6 +38,11 @@ let
     "--keep-monthly 1"
     "--keep-yearly 99"
   ];
+  command = [
+    "echo"
+    "-n"
+    "testing"
+  ];
 in
 {
   name = "restic";
@@ -80,6 +84,15 @@ in
               find /opt -mindepth 1 -maxdepth 1 ! -name a_dir # all files in /opt except for a_dir
             '';
           };
+          remote-from-command-backup = {
+            inherit
+              passwordFile
+              pruneOpts
+              command
+              ;
+            initialize = true;
+            repositoryFile = pkgs.writeText "repositoryFile" remoteFromFileRepository;
+          };
           inhibit-test = {
             inherit
               passwordFile
