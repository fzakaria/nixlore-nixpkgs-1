From: =?utf-8?q?David_S=C3=A1nchez?= <davidslt+git@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] style: remove overuse of `with lib;`
Date: Fri, 26 Jul 2024 23:54:27 +0000
Message-ID: <330295.patch.5f59cd75a2da@nixpkgs.nixlore.dev>
In-Reply-To: <330295@nixpkgs.nixlore.dev>
References: <330295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330295/commits/5f59cd75a2da4b707589473de2ea3e8aa1047ecf
X-GitHub-Login: DavSanchez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/ko/kontroll/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/kontroll/package.nix b/pkgs/by-name/ko/kontroll/package.nix
index cb3a28733cf8..ff169a1c86a0 100644
--- a/pkgs/by-name/ko/kontroll/package.nix
+++ b/pkgs/by-name/ko/kontroll/package.nix
@@ -20,11 +20,11 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [ protobuf ];
 
-  meta = with lib; {
+  meta = {
     description = "Kontroll demonstates how to control the Keymapp API, making it easy to control your ZSA keyboard from the command line and scripts";
     homepage = "https://github.com/zsa/kontroll";
-    license = licenses.mit;
-    maintainers = with maintainers; [ davsanchez ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ davsanchez ];
     mainProgram = "kontroll";
   };
 }
