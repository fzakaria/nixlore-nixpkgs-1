From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] speakersafetyd: remove `with lib;` usage
Date: Wed, 25 Jun 2025 23:28:50 +0000
Message-ID: <420070.patch.0c54773e7fcd@nixpkgs.nixlore.dev>
In-Reply-To: <420070@nixpkgs.nixlore.dev>
References: <420070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420070/commits/0c54773e7fcdd39d18d1665d4caeb0609b2ce229
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/speakersafetyd/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sp/speakersafetyd/package.nix b/pkgs/by-name/sp/speakersafetyd/package.nix
index 846a1473c34e..15fc619dc4a8 100644
--- a/pkgs/by-name/sp/speakersafetyd/package.nix
+++ b/pkgs/by-name/sp/speakersafetyd/package.nix
@@ -46,16 +46,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   dontCargoInstall = true;
   doInstallCheck = true;
 
-  meta = with lib; {
+  meta = {
     description = "Userspace daemon that implements the Smart Amp protection model";
     mainProgram = "speakersafetyd";
     homepage = "https://github.com/AsahiLinux/speakersafetyd";
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       normalcea
       flokli
       yuka
     ];
-    license = licenses.mit;
-    platforms = platforms.linux;
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
   };
 })
