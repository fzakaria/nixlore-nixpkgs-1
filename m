From: "Darwin Cereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/26] Delete pkgs/by-name/ma/managerio directory
Date: Wed, 25 Dec 2024 15:00:16 +0000
Message-ID: <368140.patch.acedef6a6c4c@nixpkgs.nixlore.dev>
In-Reply-To: <368140@nixpkgs.nixlore.dev>
References: <368140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368140/commits/acedef6a6c4c197e1273d97f40bffd91cc5fd30a
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/managerio/package.nix | 24 ------------------------
 1 file changed, 24 deletions(-)
 delete mode 100644 pkgs/by-name/ma/managerio/package.nix

diff --git a/pkgs/by-name/ma/managerio/package.nix b/pkgs/by-name/ma/managerio/package.nix
deleted file mode 100644
index e9f4818daddb..000000000000
--- a/pkgs/by-name/ma/managerio/package.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{
-  lib,
-  appimageTools,
-  fetchurl,
-}:
-appimageTools.wrapType2 rec {
-  pname = "manager-io";
-  version = "24.12.23.1999";
-  src = fetchurl {
-    url = "https://github.com/Manager-io/Manager/releases/download/${version}/Manager-linux-x64.AppImage";
-    hash = "sha256-Q4bH1cFvZfNSOWGXmg/RAOtjK6u5p2iRfUrOvetnoOs=";
-  };
-  meta = {
-    description = "Accounting software for Windows, Mac and Linux";
-    homepage = "https://www.manager.io";
-    maintainers = with lib.maintainers; [ darwincereska ];
-    license = with lib.licenses; [ unfree ]; # Unspecified freeware
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    platforms = [
-      "x86_64-linux"
-      "x86_64-darwin"
-    ];
-  };
-}
