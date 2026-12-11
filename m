From: "Willem Vanhulle" <willemvanhulle@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] bootvine: 0.2.0 -> 0.4.0
Date: Fri, 11 Dec 2026 19:36:17 +0000
Message-ID: <600978.patch.904ee43561b5@nixpkgs.nixlore.dev>
In-Reply-To: <600978@nixpkgs.nixlore.dev>
References: <600978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600978/commits/904ee43561b5086b6f3b14467b5e234be18c5c28
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://codeberg.org/wvhulle/bootvine/releases/tag/v0.4.0
Changelog: https://codeberg.org/wvhulle/bootvine/releases/tag/v0.3.0
---
 nixos/doc/manual/release-notes/rl-2705.section.md | 2 ++
 nixos/modules/services/system/bootvine.nix        | 2 +-
 nixos/tests/bootvine.nix                          | 2 +-
 pkgs/by-name/bo/bootvine/package.nix              | 6 +++---
 4 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 7165d778fb33..7a700dad81f8 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -24,6 +24,8 @@
 
 - The `boot.loader.refind` module and the `refind` package have been removed because upstream rEFInd was unmaintained.
 
+- `bootvine` was updated to 0.4.0. Since 0.3.0 it colours the screen with base16 themes. The keys under `colors` in [](#opt-services.bootvine.settings) now take semantic colour names such as `running` or `failed` instead of console colour names. Set console colour names under `console-palette` instead, for example `console-palette.running = "light-yellow"`. `bootvine defaults --format nix` prints every key with its default.
+
 - `runc` was removed from the default runtime list of `podman`. To keep the previous behavior, set `virtualisation.podman.extraRuntimes = [ pkgs.runc ]`.
 
 - `services.prosody.muc.*.roomDefaultPublic` now defaults to `false` instead of `true` to match the upstream Prosody default (`muc_room_default_public`).
diff --git a/nixos/modules/services/system/bootvine.nix b/nixos/modules/services/system/bootvine.nix
index 3d199d021768..7e0ce23bbc14 100644
--- a/nixos/modules/services/system/bootvine.nix
+++ b/nixos/modules/services/system/bootvine.nix
@@ -80,7 +80,7 @@ in
       inherit (settingsFormat) type;
       default = { };
       example = {
-        colors.tree.running-marker = "light-yellow";
+        console-palette.running = "light-yellow";
         timing.keep-final-frame-for = "500ms";
       };
       description = ''
diff --git a/nixos/tests/bootvine.nix b/nixos/tests/bootvine.nix
index 1834685d869b..0c8cbc3606f3 100644
--- a/nixos/tests/bootvine.nix
+++ b/nixos/tests/bootvine.nix
@@ -33,7 +33,7 @@
     services.bootvine = {
       enable = true;
       settings = {
-        colors.tree.running-marker = "light-yellow";
+        console-palette.running = "light-yellow";
         timing.keep-final-frame-for = "500ms";
       };
     };
diff --git a/pkgs/by-name/bo/bootvine/package.nix b/pkgs/by-name/bo/bootvine/package.nix
index ee88a0e58c70..fe9545b3c83e 100644
--- a/pkgs/by-name/bo/bootvine/package.nix
+++ b/pkgs/by-name/bo/bootvine/package.nix
@@ -12,7 +12,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bootvine";
-  version = "0.2.0";
+  version = "0.4.0";
   __structuredAttrs = true;
 
   src = fetchFromGitea {
@@ -20,10 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "wvhulle";
     repo = "bootvine";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pG3ZNAY7Ykp6zJqF9mZpTuLOSLmOqwjK5u0nFeFs4H8=";
+    hash = "sha256-dD7OrIKohcZRRXOFkHpjH0sScUyzXPT+4DCqtXldBRE=";
   };
 
-  cargoHash = "sha256-hGzxktjQLz/Fa7QayDXIcJdXNBqgkKb6ezPnd3jyRys=";
+  cargoHash = "sha256-62aBHw1Om74FzfpIzJbNOI0FUi/1wBLqFHcfGsmGBro=";
 
   cargoBuildFlags = [
     "--bin"
