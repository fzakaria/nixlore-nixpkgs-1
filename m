From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] akkoma-emoji.blobs_gg: remove use of with lib;
Date: Thu, 13 Mar 2025 03:18:56 +0000
Message-ID: <389421.patch.9cc0d12e562b@nixpkgs.nixlore.dev>
In-Reply-To: <389421@nixpkgs.nixlore.dev>
References: <389421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389421/commits/9cc0d12e562b6314665f2c602b334cc4ca3c60bd
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/akkoma/emoji/blobs_gg.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/akkoma/emoji/blobs_gg.nix b/pkgs/servers/akkoma/emoji/blobs_gg.nix
index 39522f22b1e8..19e429ebf54f 100644
--- a/pkgs/servers/akkoma/emoji/blobs_gg.nix
+++ b/pkgs/servers/akkoma/emoji/blobs_gg.nix
@@ -30,10 +30,10 @@ stdenvNoCC.mkDerivation {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Blob emoji from blobs.gg repacked as APNG";
     homepage = "https://blobs.gg";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ mvs ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mvs ];
   };
 }
