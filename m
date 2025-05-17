From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] try: remove `with lib`
Date: Sat, 17 May 2025 08:29:59 +0000
Message-ID: <407840.patch.ab68927b3e00@nixpkgs.nixlore.dev>
In-Reply-To: <407840@nixpkgs.nixlore.dev>
References: <407840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407840/commits/ab68927b3e00dd874f905b1b8e9faa4b0ae990dc
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/try/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/try/package.nix b/pkgs/by-name/tr/try/package.nix
index 87db8e54a1ac..fa6451dad9a2 100644
--- a/pkgs/by-name/tr/try/package.nix
+++ b/pkgs/by-name/tr/try/package.nix
@@ -62,15 +62,15 @@ stdenv.mkDerivation {
   '';
   versionCheckProgramArg = "-v";
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/binpash/try";
     description = "Lets you run a command and inspect its effects before changing your live system";
     mainProgram = "try";
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       pasqui23
       ezrizhu
     ];
-    license = with licenses; [ mit ];
-    platforms = platforms.linux;
+    license = with lib.licenses; [ mit ];
+    platforms = lib.platforms.linux;
   };
 }
