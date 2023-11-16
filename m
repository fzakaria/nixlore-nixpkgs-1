From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alsa-utils: fix eval
Date: Thu, 16 Nov 2023 23:46:41 +0000
Message-ID: <267984.patch.478409d4c69e@nixpkgs.nixlore.dev>
In-Reply-To: <267984@nixpkgs.nixlore.dev>
References: <267984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267984/commits/478409d4c69e0766e304de3b2b6d5ab45470f96a
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2305.section.md | 2 +-
 pkgs/by-name/al/alsa-utils/package.nix            | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index 0b54b8b32a35..21c798b3b4a4 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -660,5 +660,5 @@ If reloading the module is not an option, proceed to [Nuclear option](#sec-relea
 
 #### Nuclear option {#sec-release-23.05-migration-pipewire-nuclear}
 If all else fails, you can still manually copy the contents of the default configuration file
-from `${pkgs.pipewire.lib}/share/pipewire` to `/etc/pipewire` and edit it to fully override the default.
+from `${pkgs.pipewire}/share/pipewire` to `/etc/pipewire` and edit it to fully override the default.
 However, this should be done only as a last resort. Please talk to the Pipewire maintainers if you ever need to do this.
diff --git a/pkgs/by-name/al/alsa-utils/package.nix b/pkgs/by-name/al/alsa-utils/package.nix
index 5894f0643261..401c66beb703 100644
--- a/pkgs/by-name/al/alsa-utils/package.nix
+++ b/pkgs/by-name/al/alsa-utils/package.nix
@@ -17,7 +17,7 @@
 }:
 
 let
-  plugin-packages = [ alsa-plugins ] ++ lib.optional withPipewireLib pipewire.lib;
+  plugin-packages = [ alsa-plugins ] ++ lib.optional withPipewireLib pipewire;
 
   # Create a directory containing symlinks of all ALSA plugins.
   # This is necessary because ALSA_PLUGIN_DIR must reference only one directory.
