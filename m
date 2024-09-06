From: "aktaboot" <akhtaboot@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] monolith: add nix update script
Date: Fri, 06 Sep 2024 19:50:14 +0000
Message-ID: <340178.patch.1fe651e76ca9@nixpkgs.nixlore.dev>
In-Reply-To: <340178@nixpkgs.nixlore.dev>
References: <340178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340178/commits/1fe651e76ca98dee8fb10f715cb2c9312d8f4714
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/monolith/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/backup/monolith/default.nix b/pkgs/tools/backup/monolith/default.nix
index c1c9842fbf19..454fed104ec1 100644
--- a/pkgs/tools/backup/monolith/default.nix
+++ b/pkgs/tools/backup/monolith/default.nix
@@ -6,6 +6,7 @@
 , libiconv
 , Security
 , SystemConfiguration
+, nix-update-script
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -29,6 +30,8 @@ rustPlatform.buildRustPackage rec {
 
   checkFlags = [ "--skip=tests::cli" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Bundle any web page into a single HTML file";
     mainProgram = "monolith";
