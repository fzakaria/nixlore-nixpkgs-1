From: "Mattys Gervais" <mattysgervais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] godot_4: rename package to fit godot3
Date: Sun, 09 Jun 2024 19:24:29 +0000
Message-ID: <318609.patch.7da342240b83@nixpkgs.nixlore.dev>
In-Reply-To: <318609@nixpkgs.nixlore.dev>
References: <318609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318609/commits/7da342240b83e2980e7a1e083716aa350f1f291c
X-GitHub-Login: liperium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/godot_4-export-templates/package.nix | 4 ++--
 pkgs/top-level/all-packages.nix                      | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/godot_4-export-templates/package.nix b/pkgs/by-name/go/godot_4-export-templates/package.nix
index be1240737649..1bc0fe4db962 100644
--- a/pkgs/by-name/go/godot_4-export-templates/package.nix
+++ b/pkgs/by-name/go/godot_4-export-templates/package.nix
@@ -3,11 +3,11 @@
 # Export templates version should be kept in sync with Godot version.
 # https://docs.godotengine.org/en/stable/tutorials/export/exporting_projects.html#export-templates
 
-{ fetchzip, godot_4, ... }:
+{ fetchzip, godot4, ... }:
 
 fetchzip {
   pname = "export_templates";
   extension = "zip";
-  url = "https://github.com/godotengine/godot/releases/download/${godot_4.version}/Godot_v${godot_4.version}_export_templates.tpz";
+  url = "https://github.com/godotengine/godot/releases/download/${godot4.version}/Godot_v${godot4.version}_export_templates.tpz";
   hash = "sha256-eomGLH9lbZhl7VtHTWjJ5mxVt0Yg8LfnAnpqoCksPgs=";
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5bab9b00055c..242b04515b05 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8437,7 +8437,7 @@ with pkgs;
 
   gocryptfs = callPackage ../tools/filesystems/gocryptfs { };
 
-  godot_4 = callPackage ../development/tools/godot/4 { };
+  godot4 = callPackage ../development/tools/godot/4 { };
 
   godot3 = callPackage ../development/tools/godot/3 { };
 
