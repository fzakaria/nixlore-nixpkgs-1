From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ffsend: remove usage of with lib
Date: Wed, 25 Jun 2025 14:05:15 +0000
Message-ID: <419888.patch.e2ddb6372b95@nixpkgs.nixlore.dev>
In-Reply-To: <419888@nixpkgs.nixlore.dev>
References: <419888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419888/commits/e2ddb6372b9561f8f73819703ae2828af914dceb
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ff/ffsend/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ff/ffsend/package.nix b/pkgs/by-name/ff/ffsend/package.nix
index c2b73e9e094f..85acebce3992 100644
--- a/pkgs/by-name/ff/ffsend/package.nix
+++ b/pkgs/by-name/ff/ffsend/package.nix
@@ -63,7 +63,7 @@ rustPlatform.buildRustPackage rec {
   '';
   # There's also .elv and .ps1 completion files but I don't know where to install those
 
-  meta = with lib; {
+  meta = {
     description = "Easily and securely share files from the command line. A fully featured Firefox Send client";
     longDescription = ''
       Easily and securely share files and directories from the command line through a safe, private
@@ -72,9 +72,9 @@ rustPlatform.buildRustPackage rec {
       web browser.
     '';
     homepage = "https://gitlab.com/timvisee/ffsend";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ equirosa ];
-    platforms = platforms.unix;
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ equirosa ];
+    platforms = lib.platforms.unix;
     mainProgram = "ffsend";
   };
 }
