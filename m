From: "Darwin Cereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] Delete pkgs/by-name/ma/managerio directory
Date: Wed, 25 Dec 2024 14:50:00 +0000
Message-ID: <368136.patch.8ecf238f37de@nixpkgs.nixlore.dev>
In-Reply-To: <368136@nixpkgs.nixlore.dev>
References: <368136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368136/commits/8ecf238f37de65c3981caf17dd64711b1f6128a6
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/managerio/package.nix | 27 ---------------------------
 1 file changed, 27 deletions(-)
 delete mode 100644 pkgs/by-name/ma/managerio/package.nix

diff --git a/pkgs/by-name/ma/managerio/package.nix b/pkgs/by-name/ma/managerio/package.nix
deleted file mode 100644
index 2199b7fe61e3..000000000000
--- a/pkgs/by-name/ma/managerio/package.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  appimageTools,
-  fetchurl,
-}:
-appimageTools.wrapType2 rec {
-  pname = "manager";
-  version = "24.12.23.1999";
-  src = fetchurl {
-    url = "https://github.com/Manager-io/Manager/releases/download/${version}/Manager-linux-x64.AppImage";
-    hash = "sha256-Q4bH1cFvZfNSOWGXmg/RAOtjK6u5p2iRfUrOvetnoOs=";
-  };
-  meta = {
-    description = "Free accounting software for Windows, Mac and Linux";
-    homepage = "https://www.manager.io/";
-    maintainers = with lib.maintainers; [ darwincereska ];
-    license = with lib.licenses; [ free ]; # Unspecified freeware
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    platforms = [
-      "x86_64-linux"
-      "x86_64-darwin"
-      "aarch64-darwin"
-      # "x86_64-windows" # Windows ones are optional, really, feel free to exclude them
-      # "i686-windows"
-    ];
-  };
-}
