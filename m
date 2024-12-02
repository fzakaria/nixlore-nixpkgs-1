From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] wasabibackend: correct meta.sourceProvenance
Date: Mon, 02 Dec 2024 21:51:46 +0000
Message-ID: <361232.patch.ea36b4725afb@nixpkgs.nixlore.dev>
In-Reply-To: <361232@nixpkgs.nixlore.dev>
References: <361232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361232/commits/ea36b4725afbc4bc08985d42027b131f1089d0e8
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasabibackend/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/wasabibackend/package.nix b/pkgs/by-name/wa/wasabibackend/package.nix
index a796cdadcacd..cbda1c0f103c 100644
--- a/pkgs/by-name/wa/wasabibackend/package.nix
+++ b/pkgs/by-name/wa/wasabibackend/package.nix
@@ -59,6 +59,9 @@ buildDotnetModule rec {
       mmahut
     ];
     platforms = [ "x86_64-linux" ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    sourceProvenance = with lib.sourceTypes; [
+      binaryNativeCode # contains binaries in WalletWasabi/Microservices/Binaries
+      fromSource
+    ];
   };
 }
