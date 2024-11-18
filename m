From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] quill: remove `with lib` from meta
Date: Mon, 18 Nov 2024 11:18:18 +0000
Message-ID: <356925.patch.97954a8515b0@nixpkgs.nixlore.dev>
In-Reply-To: <356925@nixpkgs.nixlore.dev>
References: <356925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356925/commits/97954a8515b033fa03c2e2d02b51aa998bd9170e
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/quill/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/quill/default.nix b/pkgs/tools/security/quill/default.nix
index 0614c85ded37..36141b7f3c7d 100644
--- a/pkgs/tools/security/quill/default.nix
+++ b/pkgs/tools/security/quill/default.nix
@@ -62,12 +62,12 @@ rustPlatform.buildRustPackage rec {
       libiconv
     ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/dfinity/quill";
     changelog = "https://github.com/dfinity/quill/releases/tag/v${version}";
     description = "Minimalistic ledger and governance toolkit for cold wallets on the Internet Computer";
     mainProgram = "quill";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ imalison ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ imalison ];
   };
 }
