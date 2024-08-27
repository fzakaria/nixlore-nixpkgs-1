From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/sddm: remove LANG=C.UTF-8
Date: Tue, 27 Aug 2024 17:16:53 +0000
Message-ID: <337749.patch.0dfb94dbdf05@nixpkgs.nixlore.dev>
In-Reply-To: <337749@nixpkgs.nixlore.dev>
References: <337749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337749/commits/0dfb94dbdf05f5dbf7918533e9cf3d0d970e3014
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why that was there but it's evidently not necessary.
---
 nixos/modules/services/display-managers/sddm.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/services/display-managers/sddm.nix b/nixos/modules/services/display-managers/sddm.nix
index 54356f7bb617..a356c550f5d8 100644
--- a/nixos/modules/services/display-managers/sddm.nix
+++ b/nixos/modules/services/display-managers/sddm.nix
@@ -44,10 +44,7 @@ let
 
       DisplayServer = if cfg.wayland.enable then "wayland" else "x11";
     } // optionalAttrs (cfg.wayland.compositor == "kwin") {
-      GreeterEnvironment = concatStringsSep " " [
-        "LANG=C.UTF-8"
-        "QT_WAYLAND_SHELL_INTEGRATION=layer-shell"
-      ];
+      GreeterEnvironment = "QT_WAYLAND_SHELL_INTEGRATION=layer-shell";
       InputMethod = ""; # needed if we are using --inputmethod with kwin
     };
 
