From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] godot_4: require big-parallel
Date: Tue, 12 Nov 2024 01:54:29 +0000
Message-ID: <355322.patch.30fbe2995ba0@nixpkgs.nixlore.dev>
In-Reply-To: <355322@nixpkgs.nixlore.dev>
References: <355322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355322/commits/30fbe2995ba0c67d64f4e34667da887c9c37914c
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/godot_4/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/go/godot_4/package.nix b/pkgs/by-name/go/godot_4/package.nix
index a01943badade..0255b75d72b2 100644
--- a/pkgs/by-name/go/godot_4/package.nix
+++ b/pkgs/by-name/go/godot_4/package.nix
@@ -231,6 +231,11 @@ let
       };
     };
 
+    requiredSystemFeatures = [
+      # fixes: No space left on device
+      "big-parallel"
+    ];
+
     meta = {
       changelog = "https://github.com/godotengine/godot/releases/tag/${version}";
       description = "Free and Open Source 2D and 3D game engine";
