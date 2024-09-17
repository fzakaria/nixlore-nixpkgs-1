From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] asciinema-scenario: net rid of nested with
Date: Tue, 17 Sep 2024 00:47:29 +0000
Message-ID: <342425.patch.2ceb8910f694@nixpkgs.nixlore.dev>
In-Reply-To: <342425@nixpkgs.nixlore.dev>
References: <342425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342425/commits/2ceb8910f694436862ce218402ca2113b1aba4ba
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asciinema-scenario/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/as/asciinema-scenario/package.nix b/pkgs/by-name/as/asciinema-scenario/package.nix
index 99446e2ac0c2..2aff6a579d5f 100644
--- a/pkgs/by-name/as/asciinema-scenario/package.nix
+++ b/pkgs/by-name/as/asciinema-scenario/package.nix
@@ -14,11 +14,11 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-8I3mPSJ5aXvQ88nh0SWyuTq9JSTktS2lQPrXlcvD66c=";
 
-  meta = with lib; {
-    description = "Create asciinema videos from a text file";
+  meta = {
     homepage = "https://github.com/garbas/asciinema-scenario/";
-    maintainers = with maintainers; [ garbas ];
-    license = with licenses; [ mit ];
+    description = "Create asciinema videos from a text file";
+    license = with lib.licenses; [ mit ];
     mainProgram = "asciinema-scenario";
+    maintainers = with lib.maintainers; [ garbas ];
   };
 }
