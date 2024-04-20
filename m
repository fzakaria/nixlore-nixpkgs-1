From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos-rebuild: Update bash completions
Date: Sat, 20 Apr 2024 22:14:19 +0000
Message-ID: <305639.patch.aa3dce3b5a0c@nixpkgs.nixlore.dev>
In-Reply-To: <305639@nixpkgs.nixlore.dev>
References: <305639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305639/commits/aa3dce3b5a0c93c1a86bd76bd19c093afc78fcbc
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some Nix options were not handled.

The repl command was added.
---
 pkgs/os-specific/linux/nixos-rebuild/_nixos-rebuild | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/os-specific/linux/nixos-rebuild/_nixos-rebuild b/pkgs/os-specific/linux/nixos-rebuild/_nixos-rebuild
index 84e8d223bd80..d91188b9763b 100644
--- a/pkgs/os-specific/linux/nixos-rebuild/_nixos-rebuild
+++ b/pkgs/os-specific/linux/nixos-rebuild/_nixos-rebuild
@@ -58,6 +58,7 @@ _nixos-rebuild() {
     --no-registries
     --no-update-lock-file
     --no-write-lock-file
+    --accept-flake-config
 
     # Nix-copy options
     --use-substitutes --substitute-on-destination -s
@@ -71,7 +72,14 @@ _nixos-rebuild() {
     --keep-going -k
     --max-jobs -j # number
     --log-format # format
+    --quiet
+    --print-build-logs -L
+    --no-build-output -Q
+    --fallback
+    --refresh
+    --repair
     -I # NIX_PATH
+    --offline # --no-net not suggested, deprecated
   )
 
   local all_subcommands=(
@@ -84,6 +92,7 @@ _nixos-rebuild() {
     edit
     list-generations
     switch
+    repl
     test
   )
 
