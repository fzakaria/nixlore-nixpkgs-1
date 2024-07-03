From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] handbrake: get rid of nested with in meta
Date: Wed, 03 Jul 2024 21:29:15 +0000
Message-ID: <324418.patch.8cfca440342a@nixpkgs.nixlore.dev>
In-Reply-To: <324418@nixpkgs.nixlore.dev>
References: <324418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324418/commits/8cfca440342afe7d1a1fa6ce3f5aadcca17a0031
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/handbrake/package.nix | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ha/handbrake/package.nix b/pkgs/by-name/ha/handbrake/package.nix
index 20fb695d38e7..7d95fdae9126 100644
--- a/pkgs/by-name/ha/handbrake/package.nix
+++ b/pkgs/by-name/ha/handbrake/package.nix
@@ -253,21 +253,19 @@ let
       };
     };
 
-    meta = with lib; {
+    meta = {
       homepage = "https://handbrake.fr/";
       description = "Tool for converting video files and ripping DVDs";
       longDescription = ''
-        Tool for converting and remuxing video files
-        into selection of modern and widely supported codecs
-        and containers. Very versatile and customizable.
-        Package provides:
-        CLI - `HandbrakeCLI`
-        GTK GUI - `ghb`
+        Tool for converting and remuxing video files into selection of modern
+        and widely supported codecs and containers. Very versatile and
+        customizable.
       '';
-      license = licenses.gpl2Only;
-      maintainers = with maintainers; [ Anton-Latukha wmertens ];
-      platforms = with platforms; unix;
-      broken = stdenv.isDarwin;  # https://github.com/NixOS/nixpkgs/pull/297984#issuecomment-2016503434
+      license = lib.licenses.gpl2Only;
+      maintainers = with lib.maintainers; [ Anton-Latukha wmertens ];
+      platforms = lib.platforms.unix;
+      # https://github.com/NixOS/nixpkgs/pull/297984#issuecomment-2016503434
+      broken = stdenv.isDarwin;
     };
   };
 in
