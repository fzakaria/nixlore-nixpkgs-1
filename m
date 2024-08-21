From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyprlandPlugins.hyprspace: add update script
Date: Wed, 21 Aug 2024 18:11:19 +0000
Message-ID: <336376.patch.1ba63079be84@nixpkgs.nixlore.dev>
In-Reply-To: <336376@nixpkgs.nixlore.dev>
References: <336376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336376/commits/1ba63079be8460758ffb97df1c6b39434d2fca98
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/hyprwm/hyprland-plugins/hyprspace.nix      | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprspace.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprspace.nix
index a084ddb4859c..ff658d30ce15 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprspace.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprspace.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   hyprland,
   mkHyprlandPlugin,
+  unstableGitUpdater,
 }:
 
 mkHyprlandPlugin hyprland {
@@ -27,6 +28,8 @@ mkHyprlandPlugin hyprland {
     runHook postInstall
   '';
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = {
     homepage = "https://github.com/KZDKM/Hyprspace";
     description = "Workspace overview plugin for Hyprland";
