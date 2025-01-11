From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orchis-theme: add more options
Date: Sat, 11 Jan 2025 02:29:44 +0000
Message-ID: <372816.patch.5d7d98189b6c@nixpkgs.nixlore.dev>
In-Reply-To: <372816@nixpkgs.nixlore.dev>
References: <372816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372816/commits/5d7d98189b6c40e7ec61a7800ecb88526c516f1a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orchis-theme/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/or/orchis-theme/package.nix b/pkgs/by-name/or/orchis-theme/package.nix
index fcb63679336b..ddbdefc12a5d 100644
--- a/pkgs/by-name/or/orchis-theme/package.nix
+++ b/pkgs/by-name/or/orchis-theme/package.nix
@@ -7,6 +7,10 @@
   gtk-engine-murrine,
   sassc,
   border-radius ? null, # Suggested: 2 < value < 16
+  theme ? [ "all" ],
+  color ? [ ],
+  icon ? [ "nixos" ],
+  size ? [ ],
   tweaks ? [ ], # can be "solid" "compact" "black" "primary" "macos" "submenu" "nord|dracula"
   withWallpapers ? false,
 }:
@@ -62,7 +66,11 @@ lib.checkListOfEnum "${pname}: theme tweaks" validTweaks tweaks
 
     installPhase = ''
       runHook preInstall
-      bash install.sh -d $out/share/themes -t all \
+      bash install.sh -d $out/share/themes \
+        ${lib.optionalString (theme != [ ]) "--theme " + builtins.toString theme} \
+        ${lib.optionalString (color != [ ]) "--color " + builtins.toString color} \
+        ${lib.optionalString (icon != [ ]) "--icon " + builtins.toString icon} \
+        ${lib.optionalString (size != [ ]) "--size " + builtins.toString size} \
         ${lib.optionalString (tweaks != [ ]) "--tweaks " + builtins.toString tweaks} \
         ${lib.optionalString (border-radius != null) (
           "--round " + builtins.toString border-radius + "px"
