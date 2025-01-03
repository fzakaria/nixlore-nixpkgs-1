From: "Nicola Squartini" <tensor5@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitbox: add more meta-attributes
Date: Fri, 03 Jan 2025 17:51:40 +0000
Message-ID: <370678.patch.db7b7fa9852a@nixpkgs.nixlore.dev>
In-Reply-To: <370678@nixpkgs.nixlore.dev>
References: <370678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370678/commits/db7b7fa9852ab3d8b9759425c10c5a7f8e4b6de4
X-GitHub-Login: tensor5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitbox/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bitbox/package.nix b/pkgs/by-name/bi/bitbox/package.nix
index b59bad835f55..cb040646f516 100644
--- a/pkgs/by-name/bi/bitbox/package.nix
+++ b/pkgs/by-name/bi/bitbox/package.nix
@@ -81,9 +81,14 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Companion app for the BitBox02 hardware wallet";
     homepage = "https://bitbox.swiss/app/";
+    downloadPage = "https://github.com/BitBoxSwiss/bitbox-wallet-app";
+    changelog = "https://github.com/BitBoxSwiss/bitbox-wallet-app/blob/master/CHANGELOG.md#${
+      builtins.replaceStrings [ "." ] [ "" ] version
+    }";
     license = lib.licenses.asl20;
-    mainProgram = "bitbox";
     maintainers = [ lib.maintainers.tensor5 ];
+    mainProgram = "bitbox";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
     platforms = [ "x86_64-linux" ];
   };
 }
