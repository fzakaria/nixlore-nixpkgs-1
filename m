From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] godot3-mono: inherit updateScript from godot3
Date: Fri, 11 Dec 2026 12:32:45 +0000
Message-ID: <600773.patch.f3bd2af6383a@nixpkgs.nixlore.dev>
In-Reply-To: <600773@nixpkgs.nixlore.dev>
References: <600773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600773/commits/f3bd2af6383ab601f9301a3fd54e4dc7c5b07ec2
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/tools/godot/3/mono/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/godot/3/mono/default.nix b/pkgs/development/tools/godot/3/mono/default.nix
index 5d0490f660c2..f247c0634e9d 100644
--- a/pkgs/development/tools/godot/3/mono/default.nix
+++ b/pkgs/development/tools/godot/3/mono/default.nix
@@ -51,6 +51,7 @@
       installedGodotShortcutDisplayName = "Godot Engine (Mono) 3";
 
       passthru = {
+        inherit (base.passthru) updateScript;
         make-deps = callPackage ./make-deps.nix { };
       };
     }
