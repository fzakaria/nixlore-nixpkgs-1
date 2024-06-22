From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] remove with.lib;
Date: Sat, 22 Jun 2024 12:12:21 +0000
Message-ID: <321747.patch.fdef98ea30cc@nixpkgs.nixlore.dev>
In-Reply-To: <321747@nixpkgs.nixlore.dev>
References: <321747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321747/commits/fdef98ea30cc39b28e24367f548d809d33d5adb6
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/ear2ctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ea/ear2ctl/package.nix b/pkgs/by-name/ea/ear2ctl/package.nix
index 5056eeb925ca..ebb255b37cdb 100644
--- a/pkgs/by-name/ea/ear2ctl/package.nix
+++ b/pkgs/by-name/ea/ear2ctl/package.nix
@@ -17,11 +17,11 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [ dbus ];
 
-  meta = with lib; {
+  meta = {
     description = "Linux controller for the Nothing Ear (2)";
     homepage = "https://gitlab.com/bharadwaj-raju/ear2ctl";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
     mainProgram = "ear2ctl";
   };
 }
