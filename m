From: "sodiboo" <git@sodi.boo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] simutrans: set sourceProvenance
Date: Wed, 01 May 2024 23:52:16 +0000
Message-ID: <308395.patch.135217df302b@nixpkgs.nixlore.dev>
In-Reply-To: <308395@nixpkgs.nixlore.dev>
References: <308395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308395/commits/135217df302bd5d5cb399a3182a77aa3877ee916
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simutrans/package.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/by-name/si/simutrans/package.nix b/pkgs/by-name/si/simutrans/package.nix
index 9c34c876b859..d3cf08185423 100644
--- a/pkgs/by-name/si/simutrans/package.nix
+++ b/pkgs/by-name/si/simutrans/package.nix
@@ -350,6 +350,22 @@ let
 
       meta = simutrans-bin.meta // {
         hydraPlatforms = [ ];
+
+        # re-setting this for clarity, because there is a semantic difference
+        sourceProvenance = [
+          # Here, we obviously have the source code of the game,
+          # BUT we also include the paksets, which can contain Squirrel scripts.
+          #
+          # This language allows compilation to bytecode, but Simutrans does not do that.
+          # The paksets all contain Squirrel source code, which is compiled at runtime.
+          # You can prove this to yourself by running this command:
+          #
+          #     fd '\.nut$' $(nix build --print-out-paths --no-link .#simutrans)
+          #
+          # And looking at any of these files will show you that they are source files.
+          # So, they also have a source provenance of `fromSource`.
+          lib.sourceTypes.fromSource
+        ];
       };
     };
 
@@ -452,6 +468,9 @@ let
         Makuru
       ];
       platforms = lib.platforms.linux; # TODO: ++ darwin;
+      sourceProvenance = [
+        lib.sourceTypes.fromSource
+      ];
     };
   };
 in
