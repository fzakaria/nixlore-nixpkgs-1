From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] ddnet-server: fix Darwin build
Date: Tue, 01 Apr 2025 14:59:58 +0000
Message-ID: <395203.patch.fd7733431852@nixpkgs.nixlore.dev>
In-Reply-To: <395203@nixpkgs.nixlore.dev>
References: <395203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395203/commits/fd7733431852e867f6c69909d79a8786497ffaf9
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The server variant of the ddnet package does not ship the client, so we
don't need to patch in libsteam_api.dylib

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit acd3e908a016233657989d5e7ca4353618ccd664)
---
 pkgs/games/ddnet/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/ddnet/default.nix b/pkgs/games/ddnet/default.nix
index 7ab1ef89e2e7..f55f18b2d895 100644
--- a/pkgs/games/ddnet/default.nix
+++ b/pkgs/games/ddnet/default.nix
@@ -115,7 +115,7 @@ stdenv.mkDerivation rec {
     rm -rf $out/share/metainfo
   '';
 
-  preFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+  preFixup = lib.optionalString (stdenv.hostPlatform.isDarwin && buildClient) ''
     # Upstream links against <prefix>/lib while it installs this library in <prefix>/lib/ddnet
     install_name_tool -change "$out/lib/libsteam_api.dylib" "$out/lib/ddnet/libsteam_api.dylib" "$out/bin/DDNet"
   '';
