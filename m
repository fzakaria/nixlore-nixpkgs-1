From: "Marius Niveri" <mniveri@cc.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hyprlandPlugins.hyprfocus: 0-unstable-2024-01-04 -> 0-unstable-2025-04-01
Date: Fri, 04 Apr 2025 22:07:21 +0000
Message-ID: <396134.patch.e3f71c65605e@nixpkgs.nixlore.dev>
In-Reply-To: <396134@nixpkgs.nixlore.dev>
References: <396134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396134/commits/e3f71c65605eec92d39450021f05028428482ae9
X-GitHub-Login: m4r1vs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

repo is unmaintained and broken. There is another maintained forked that
works with the latest Hyprland Version (0.48). Use that one
---
 .../hyprwm/hyprland-plugins/hyprfocus.nix                | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprfocus.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprfocus.nix
index 15dc04ba1d01..c8f6b84c076d 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprfocus.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprfocus.nix
@@ -8,13 +8,13 @@
 
 mkHyprlandPlugin hyprland {
   pluginName = "hyprfocus";
-  version = "0-unstable-2025-01-04";
+  version = "0-unstable-2025-04-01";
 
   src = fetchFromGitHub {
-    owner = "pyt0xic";
+    owner = "daxisunder";
     repo = "hyprfocus";
-    rev = "de6eaf5846b970b697bdf0e20e731b9fbe08654d";
-    hash = "sha256-o8uDSynpHAgpQZMjXyDiyQbxi+QgxY62uZeB08PcL/A=";
+    rev = "8061b05a04432da5331110e0ffaa8c81e1035725";
+    hash = "sha256-n8lCf4zQehWEK6UJWcLuGUausXuRgqggGuidc85g20I=";
   };
 
   installPhase = ''
@@ -33,6 +33,5 @@ mkHyprlandPlugin hyprland {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ donovanglover ];
     platforms = lib.platforms.linux;
-    broken = true; # Doesn't work on Hyprland v0.47.0+
   };
 }
