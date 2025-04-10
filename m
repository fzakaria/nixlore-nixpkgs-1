From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] cosmic-notifications: remove `with lib` from meta
Date: Thu, 10 Apr 2025 20:25:25 +0000
Message-ID: <397800.patch.84e3fc5e5aac@nixpkgs.nixlore.dev>
In-Reply-To: <397800@nixpkgs.nixlore.dev>
References: <397800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397800/commits/84e3fc5e5aac7d86cffcb9b196f0cf517aef2c70
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-notifications/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-notifications/package.nix b/pkgs/by-name/co/cosmic-notifications/package.nix
index b14bff94f0e1..9e34398e0b19 100644
--- a/pkgs/by-name/co/cosmic-notifications/package.nix
+++ b/pkgs/by-name/co/cosmic-notifications/package.nix
@@ -53,12 +53,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
       ;
   };
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/pop-os/cosmic-notifications";
     description = "Notifications for the COSMIC Desktop Environment";
     mainProgram = "cosmic-notifications";
-    license = licenses.gpl3Only;
-    maintainers = teams.cosmic.members;
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3Only;
+    maintainers = lib.teams.cosmic.members;
+    platforms = lib.platforms.linux;
   };
 })
