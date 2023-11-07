From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tokyo-night-gtk: unstable-2023-01-17 -> unstable-2023-05-30
Date: Tue, 07 Nov 2023 23:45:39 +0000
Message-ID: <262049.c1800433349@nixpkgs.nixlore.dev>
In-Reply-To: <262049@nixpkgs.nixlore.dev>
References: <262049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262049#issuecomment-1800433349
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done.

```diff                
diff --git a/pkgs/data/themes/tokyo-night-gtk/default.nix b/pkgs/data/themes/tokyo-night-gtk/default.nix
index ac6368e3c157..dc3273e695b1 100644
--- a/pkgs/data/themes/tokyo-night-gtk/default.nix
+++ b/pkgs/data/themes/tokyo-night-gtk/default.nix
@@ -1,6 +1,8 @@
 { lib
 , callPackage
 , runCommand
+, gtk-engine-murrine
+, gnome-themes-extra
 }:
 
 let
@@ -16,7 +18,14 @@ let
   }) (lib.importJSON ./variants.json);
 in packages // {
   # Not using `symlinkJoin` because it's massively inefficient in this case
-  full = runCommand "${prefix}_full" { preferLocalBuild = true; } ''
+  full = runCommand "${prefix}_full" {
+    preferLocalBuild = true;
+
+    propagatedUserEnvPkgs = [
+      gtk-engine-murrine
+      gnome-themes-extra
+    ];
+  } ''
     mkdir -p $out/share/{icons,themes,${prefix}}
 
     ${lib.concatStrings (lib.forEach (lib.attrValues (lib.attrsets.mergeAttrsList (lib.attrValues packages))) (variant:
```
