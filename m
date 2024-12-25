From: "Darwin Cereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/26] Update pkgs/by-name/ma/managerio/package.nix
Date: Wed, 25 Dec 2024 15:00:10 +0000
Message-ID: <368140.patch.1b277df15530@nixpkgs.nixlore.dev>
In-Reply-To: <368140@nixpkgs.nixlore.dev>
References: <368140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368140/commits/1b277df15530c451006a1d33902d8f12250d18bf
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Leah Amelia Chen <github@acc.pluie.me>
---
 pkgs/by-name/ma/managerio/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ma/managerio/package.nix b/pkgs/by-name/ma/managerio/package.nix
index 7aa958848bd2..5ebe4dcfd29d 100644
--- a/pkgs/by-name/ma/managerio/package.nix
+++ b/pkgs/by-name/ma/managerio/package.nix
@@ -14,5 +14,14 @@ appimageTools.wrapType2 rec {
     description = "Free accounting software for Windows, Mac and Linux";
     homepage = "https://www.manager.io/";
     maintainers = with lib.maintainers; [ darwincereska ];
+    platforms = [
+      "x86_64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+      # "x86_64-windows" # Windows ones are optional, really, feel free to exclude them
+      # "i686-windows"
+   ];
+   license = with lib.licenses; [ free ]; # Unspecified freeware
+   sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 }
