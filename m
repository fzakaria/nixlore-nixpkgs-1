From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprlandPlugins.hyprfocus: fix build
Date: Fri, 03 Jan 2025 15:08:23 +0000
Message-ID: <370636.patch.db3c2922ab7e@nixpkgs.nixlore.dev>
In-Reply-To: <370636@nixpkgs.nixlore.dev>
References: <370636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370636/commits/db3c2922ab7e048b9983535e1acbe7200af07e81
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hyprwm/hyprland-plugins/hyprfocus.nix              | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprfocus.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprfocus.nix
index a3f80eb83607..befba9e11a3d 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprfocus.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprfocus.nix
@@ -3,12 +3,13 @@
   mkHyprlandPlugin,
   hyprland,
   fetchFromGitHub,
+  fetchpatch2,
   nix-update-script,
 }:
 
 mkHyprlandPlugin hyprland {
   pluginName = "hyprfocus";
-  version = "0-unstable-2024-10-09";
+  version = "0-unstable-2024-11-09";
 
   src = fetchFromGitHub {
     owner = "pyt0xic";
@@ -17,6 +18,13 @@ mkHyprlandPlugin hyprland {
     hash = "sha256-qIl7opF7fA1ZmC91TGQ7D12tB7kHc6Sn9DrfUN6sbBY=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/pyt0xic/hyprfocus/commit/e7d9ee3c470b194fe16179ff2f16fc4233e928ef.patch";
+      hash = "sha256-iETrtvoIZfcaD3TcKIIwFL8Rua0dFEqboml9AgQ/RZ0=";
+    })
+  ];
+
   installPhase = ''
     runHook preInstall
 
