From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] butterfly: add license and sourceProvenance for pdfium binaries
Date: Wed, 06 Nov 2024 10:18:36 +0000
Message-ID: <353984.patch.95973ffac3d9@nixpkgs.nixlore.dev>
In-Reply-To: <353984@nixpkgs.nixlore.dev>
References: <353984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353984/commits/95973ffac3d978a6f46cf8ec82a50c6e0bea9f18
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/butterfly/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/bu/butterfly/package.nix b/pkgs/by-name/bu/butterfly/package.nix
index dd45371ca31d..bf7a399b14c1 100644
--- a/pkgs/by-name/bu/butterfly/package.nix
+++ b/pkgs/by-name/bu/butterfly/package.nix
@@ -70,8 +70,13 @@ flutter.buildFlutterApplication {
     license = with lib.licenses; [
       agpl3Plus
       cc-by-sa-40
+      asl20 # pdfium-binaries
     ];
     maintainers = with lib.maintainers; [ aucub ];
     platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode # pdfium-binaries
+    ];
   };
 }
