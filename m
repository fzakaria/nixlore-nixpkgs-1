From: "n0rc" <n0rc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] remove retrocompat, add incompat release notes
Date: Tue, 25 Feb 2025 17:09:23 +0000
Message-ID: <385064.patch.98d86413f7cd@nixpkgs.nixlore.dev>
In-Reply-To: <385064@nixpkgs.nixlore.dev>
References: <385064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385064/commits/98d86413f7cd4f808a15b4013bee671046f5f3e4
X-GitHub-Login: n0rc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2505.section.md  |  5 ++++-
 .../services/network-filesystems/rsyncd.nix        | 14 +-------------
 2 files changed, 5 insertions(+), 14 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 06345d9e2e16..04e2d4a96833 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -460,10 +460,13 @@
   There is also a breaking change in the handling of CUDA. Instead of using a CUDA compatible jaxlib
   as before, you can use plugins like `python3Packages.jax-cuda12-plugin`.
 
-
 - `services.netbird.tunnels` was renamed to [`services.netbird.clients`](#opt-services.netbird.clients),
   hardened (using dedicated less-privileged users) and significantly extended.
 
+- `services.rsyncd.settings` now supports only two attributes `sections` and `globalSection`.
+  As a result, all sections previously defined under `services.rsyncd.settings` must now be put in `services.rsyncd.settings.sections`.
+  Global settings must now be placed in `services.rsyncd.settings.globalSection` instead of `services.rsyncd.settings.global`.
+
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
 ## Other Notable Changes {#sec-release-25.05-notable-changes}
diff --git a/nixos/modules/services/network-filesystems/rsyncd.nix b/nixos/modules/services/network-filesystems/rsyncd.nix
index d76f028de9d4..209e826c37c9 100644
--- a/nixos/modules/services/network-filesystems/rsyncd.nix
+++ b/nixos/modules/services/network-filesystems/rsyncd.nix
@@ -22,10 +22,7 @@ in
       };
 
       settings = lib.mkOption {
-        type = lib.types.oneOf [
-          settingsFormat.type
-          (pkgs.formats.ini { }).type # Retrocompatibility
-        ];
+        inherit (settingsFormat) type;
         default = { };
         example = {
           globalSection = {
@@ -55,15 +52,6 @@ in
           Configuration for rsyncd. See
           {manpage}`rsyncd.conf(5)`.
         '';
-        apply =
-          val:
-          if (lib.typeOf val == "ini") then
-            {
-              sections = lib.removeAttrs val [ "global" ];
-              globalSection = val.global;
-            }
-          else
-            val;
       };
 
       socketActivated = lib.mkOption {
