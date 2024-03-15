From: "Patrizio Bekerle" <patrizio@bekerle.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gittyup: fix file-open dialog under plasma6 and add maintainer pbek
Date: Fri, 15 Mar 2024 07:55:17 +0000
Message-ID: <296096.patch.93cf479da38d@nixpkgs.nixlore.dev>
In-Reply-To: <296096@nixpkgs.nixlore.dev>
References: <296096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296096/commits/93cf479da38d35174fddf5a02cbca649c2e0f28b
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/gittyup/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/gittyup/default.nix b/pkgs/applications/version-management/gittyup/default.nix
index 822ff838df0c..4db4fabcfb71 100644
--- a/pkgs/applications/version-management/gittyup/default.nix
+++ b/pkgs/applications/version-management/gittyup/default.nix
@@ -13,6 +13,7 @@
 , pkg-config
 , qtbase
 , qttools
+, kio
 , wrapQtAppsHook
 }:
 
@@ -57,6 +58,7 @@ stdenv.mkDerivation rec {
     openssl
     qtbase
     qttools
+    kio
   ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
     CoreFoundation
     Security
@@ -71,7 +73,7 @@ stdenv.mkDerivation rec {
     description = "A graphical Git client designed to help you understand and manage your source code history";
     homepage = "https://murmele.github.io/Gittyup";
     license = with licenses; [ mit ];
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ pbek ];
     platforms = platforms.unix;
     broken = stdenv.isDarwin;
   };
