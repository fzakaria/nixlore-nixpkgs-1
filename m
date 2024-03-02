From: "Jan Likar" <jan.likar@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ssb-patchwork: refactor
Date: Sat, 02 Mar 2024 14:29:12 +0000
Message-ID: <292799.patch.d11fadba7720@nixpkgs.nixlore.dev>
In-Reply-To: <292799@nixpkgs.nixlore.dev>
References: <292799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292799/commits/d11fadba772048b6115ae35c796716a77db440e7
X-GitHub-Login: JanLikar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit supresses an error message during the install.

`makeDesktopItem.icon` may not contain a file extension when using
relative paths.

Tested on 23.11 with Plasma 5.
---
 pkgs/applications/networking/ssb-patchwork/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/ssb-patchwork/default.nix b/pkgs/applications/networking/ssb-patchwork/default.nix
index 91875c1b5584..9e1f59f0bed6 100644
--- a/pkgs/applications/networking/ssb-patchwork/default.nix
+++ b/pkgs/applications/networking/ssb-patchwork/default.nix
@@ -22,7 +22,7 @@ let
   desktopItem = makeDesktopItem {
     name = "ssb-patchwork";
     exec = "${binary}/bin/ssb-patchwork";
-    icon = "ssb-patchwork.png";
+    icon = "ssb-patchwork";
     comment = "Client for the decentralized social network Secure Scuttlebutt";
     desktopName = "Patchwork";
     genericName = "Patchwork";
