From: "Jeff Huffman" <tejing@tejing.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/syncoid: change sshKey options to disallow path-types
Date: Wed, 08 Nov 2023 15:35:26 +0000
Message-ID: <266284.patch.2979d63ebbbf@nixpkgs.nixlore.dev>
In-Reply-To: <266284@nixpkgs.nixlore.dev>
References: <266284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266284/commits/2979d63ebbbff51901879173fff3b4124da07721
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous behavior obfuscates the default behaviors of the nix
language with regard to strings and paths. Better to give an error and
let them learn the correct way to do what they wanted than to silently
fix their mistake and enhance the misunderstanding.
---
 nixos/doc/manual/release-notes/rl-2405.section.md | 2 ++
 nixos/modules/services/backup/syncoid.nix         | 8 ++++----
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index 70ee02183f4f..f805cadb045a 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -159,6 +159,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
   - If [`system.stateVersion`](#opt-system.stateVersion) is >=23.11, `pkgs.nextcloud27` will be installed by default.
   - Please note that an upgrade from v26 (or older) to v28 directly is not possible. Please upgrade to `nextcloud27` (or earlier) first. Nextcloud prohibits skipping major versions while upgrading. You can upgrade by declaring [`services.nextcloud.package = pkgs.nextcloud27;`](options.html#opt-services.nextcloud.package).
 
+- The options `services.syncoid.sshKey` and `services.syncoid.commands.<name>.sshKey` now only accept nulls or strings, not path-types.
+
 - The vendored third party libraries have been mostly removed from `cudaPackages.nsight_systems`, which we now only ship for `cudaPackages_11_8` and later due to outdated dependencies. Users comfortable with the vendored dependencies may use `overrideAttrs` to amend the `postPatch` phase and the `meta.broken` correspondingly. Alternatively, one could package the deprecated `boost170` locally, as required for `cudaPackages_11_4.nsight_systems`.
 
 - The `cudaPackages` package scope has been updated to `cudaPackages_12`.
diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
index 7b8d3b431309..f867f2d0dafb 100644
--- a/nixos/modules/services/backup/syncoid.nix
+++ b/nixos/modules/services/backup/syncoid.nix
@@ -123,10 +123,10 @@ in
     };
 
     sshKey = mkOption {
-      type = with types; nullOr (coercedTo path toString str);
+      type = types.nullOr types.str;
       default = null;
       description = lib.mdDoc ''
-        SSH private key file to use to login to the remote system. Can be
+        Path to the SSH private key file to use to login to the remote system. Can be
         overridden in individual commands.
       '';
     };
@@ -203,9 +203,9 @@ in
           recursive = mkEnableOption (lib.mdDoc ''the transfer of child datasets'');
 
           sshKey = mkOption {
-            type = with types; nullOr (coercedTo path toString str);
+            type = types.nullOr types.str;
             description = lib.mdDoc ''
-              SSH private key file to use to login to the remote system.
+              Path to the SSH private key file to use to login to the remote system.
               Defaults to {option}`services.syncoid.sshKey` option.
             '';
           };
