From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] akkoma-emoji.blobs_gg: remove use of with lib;
Date: Tue, 11 Feb 2025 15:40:10 +0000
Message-ID: <381201.patch.1f4b266f2aae@nixpkgs.nixlore.dev>
In-Reply-To: <381201@nixpkgs.nixlore.dev>
References: <381201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381201/commits/1f4b266f2aae7799f0b1bdd19f91def607ef329a
X-GitHub-Login: illdefined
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
