From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] ngrok: reuse lib.platforms.unix
Date: Sun, 21 Jul 2024 12:29:43 +0000
Message-ID: <328897.patch.7060223db813@nixpkgs.nixlore.dev>
In-Reply-To: <328897@nixpkgs.nixlore.dev>
References: <328897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328897/commits/7060223db813ea6365f54fa67711d2f7c95de6d1
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ngrok/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ng/ngrok/package.nix b/pkgs/by-name/ng/ngrok/package.nix
index 5c290005e60d..fccf5c841e95 100644
--- a/pkgs/by-name/ng/ngrok/package.nix
+++ b/pkgs/by-name/ng/ngrok/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation {
     homepage = "https://ngrok.com/";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.unfree;
-    platforms = [ "i686-linux" "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
+    platforms = lib.platforms.unix;
     maintainers = with maintainers; [ bobvanderlinden brodes ];
     mainProgram = "ngrok";
   };
