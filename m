From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyprlandPlugins.hypr-dynamic-cursors: add update script
Date: Mon, 12 Aug 2024 17:20:33 +0000
Message-ID: <334186.patch.78d64bd15d62@nixpkgs.nixlore.dev>
In-Reply-To: <334186@nixpkgs.nixlore.dev>
References: <334186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334186/commits/78d64bd15d6265d2d549d3957d47efe9cb5ba768
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix           | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix
index d4958de29188..6b16f3c5c7e5 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix
@@ -3,6 +3,7 @@
   mkHyprlandPlugin,
   fetchFromGitHub,
   hyprland,
+  unstableGitUpdater,
 }:
 
 mkHyprlandPlugin hyprland {
@@ -27,6 +28,8 @@ mkHyprlandPlugin hyprland {
     runHook postInstall
   '';
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = {
     description = "Plugin to make your Hyprland cursor more realistic";
     homepage = "https://github.com/VirtCode/hypr-dynamic-cursors";
