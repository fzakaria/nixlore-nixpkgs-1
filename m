From: "pcasaretto" <pcasaretto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caffeine: change platforms to use platforms.darwin
Date: Tue, 20 Feb 2024 18:02:20 +0000
Message-ID: <290228.patch.78b09b40d0ab@nixpkgs.nixlore.dev>
In-Reply-To: <290228@nixpkgs.nixlore.dev>
References: <290228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290228/commits/78b09b40d0aba5fba6eee8e8dd384db1f78f105a
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change allows ARM based Macs to use caffeine.
---
 pkgs/tools/misc/caffeine/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/caffeine/default.nix b/pkgs/tools/misc/caffeine/default.nix
index 6c8995192a14..caeba4e4cbf5 100644
--- a/pkgs/tools/misc/caffeine/default.nix
+++ b/pkgs/tools/misc/caffeine/default.nix
@@ -31,7 +31,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://intelliscapesolutions.com/apps/caffeine";
     license = licenses.mit;
     maintainers = with maintainers; [ emilytrau Enzime ];
-    platforms = [ "x86_64-darwin" ];
+    platforms = platforms.darwin;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 })
