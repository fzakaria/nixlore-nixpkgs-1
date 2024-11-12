From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] termscp: remove `with lib;`, order `meta` attrs
Date: Tue, 12 Nov 2024 15:50:33 +0000
Message-ID: <355461.patch.1500c7ce7aa3@nixpkgs.nixlore.dev>
In-Reply-To: <355461@nixpkgs.nixlore.dev>
References: <355461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355461/commits/1500c7ce7aa36399546118a230d4a9efbaec2e3f
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/termscp/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/termscp/default.nix b/pkgs/tools/networking/termscp/default.nix
index 122fe50e3ab0..27504f22e61f 100644
--- a/pkgs/tools/networking/termscp/default.nix
+++ b/pkgs/tools/networking/termscp/default.nix
@@ -56,12 +56,14 @@ rustPlatform.buildRustPackage rec {
   # Requires network access
   doCheck = false;
 
-  meta = with lib; {
+  meta = {
+    changelog = "https://github.com/veeso/termscp/blob/v${version}/CHANGELOG.md";
     description = "Feature rich terminal UI file transfer and explorer with support for SCP/SFTP/FTP/S3/SMB";
     homepage = "https://github.com/veeso/termscp";
-    changelog = "https://github.com/veeso/termscp/blob/v${version}/CHANGELOG.md";
-    license = with licenses; [ mit ];
-    maintainers = with maintainers; [ fab ];
+    license = lib.licenses.mit;
     mainProgram = "termscp";
+    maintainers = with lib.maintainers; [
+      fab
+    ];
   };
 }
