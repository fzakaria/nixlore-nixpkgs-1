From: "l1npengtul" <l1npengtul@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] fix errors add nixfmt
Date: Tue, 07 Jan 2025 11:34:34 +0000
Message-ID: <371759.patch.7d49b00a39b1@nixpkgs.nixlore.dev>
In-Reply-To: <371759@nixpkgs.nixlore.dev>
References: <371759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371759/commits/7d49b00a39b1f74e480be3e1716ee872e27eb601
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/airwin2rack/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ai/airwin2rack/package.nix b/pkgs/by-name/ai/airwin2rack/package.nix
index 461496dcf818..5bdeea7b7671 100644
--- a/pkgs/by-name/ai/airwin2rack/package.nix
+++ b/pkgs/by-name/ai/airwin2rack/package.nix
@@ -214,8 +214,10 @@ stdenv.mkDerivation {
     description = "JUCE Plugin Version of Airwindows Consolidated";
     homepage = "https://airwindows.com/";
     platforms = [ "x86_64-linux" ];
-    license = with lib.licenses
-      [ mit ] ++ lib.optional enableVCVRack [
+    license =
+      with lib.licenses;
+      [ mit ]
+      ++ lib.optional enableVCVRack [
         gpl3Plus
         cc-by-nc-40
         unfreeRedistributable
