From: "Darwin Cereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/26] Update package.nix
Date: Wed, 25 Dec 2024 15:00:15 +0000
Message-ID: <368140.patch.5507b054d7d9@nixpkgs.nixlore.dev>
In-Reply-To: <368140@nixpkgs.nixlore.dev>
References: <368140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368140/commits/5507b054d7d90cb6e6061296680cce689107a5cb
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/managerio/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ma/managerio/package.nix b/pkgs/by-name/ma/managerio/package.nix
index 2199b7fe61e3..e9f4818daddb 100644
--- a/pkgs/by-name/ma/managerio/package.nix
+++ b/pkgs/by-name/ma/managerio/package.nix
@@ -4,24 +4,21 @@
   fetchurl,
 }:
 appimageTools.wrapType2 rec {
-  pname = "manager";
+  pname = "manager-io";
   version = "24.12.23.1999";
   src = fetchurl {
     url = "https://github.com/Manager-io/Manager/releases/download/${version}/Manager-linux-x64.AppImage";
     hash = "sha256-Q4bH1cFvZfNSOWGXmg/RAOtjK6u5p2iRfUrOvetnoOs=";
   };
   meta = {
-    description = "Free accounting software for Windows, Mac and Linux";
-    homepage = "https://www.manager.io/";
+    description = "Accounting software for Windows, Mac and Linux";
+    homepage = "https://www.manager.io";
     maintainers = with lib.maintainers; [ darwincereska ];
-    license = with lib.licenses; [ free ]; # Unspecified freeware
+    license = with lib.licenses; [ unfree ]; # Unspecified freeware
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     platforms = [
       "x86_64-linux"
       "x86_64-darwin"
-      "aarch64-darwin"
-      # "x86_64-windows" # Windows ones are optional, really, feel free to exclude them
-      # "i686-windows"
     ];
   };
 }
