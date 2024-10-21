From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/23] bencodetools: use stdenv.buildPlatform.canExecute
Date: Mon, 21 Oct 2024 09:41:32 +0000
Message-ID: <350195.patch.191df7805ef7@nixpkgs.nixlore.dev>
In-Reply-To: <350195@nixpkgs.nixlore.dev>
References: <350195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350195/commits/191df7805ef768162ad63e42509a6339ce3ad6c8
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/bencodetools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/bencodetools/default.nix b/pkgs/development/libraries/bencodetools/default.nix
index 7a826efa7ef7..b6a9ab68dda0 100644
--- a/pkgs/development/libraries/bencodetools/default.nix
+++ b/pkgs/development/libraries/bencodetools/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
   ];
 
   # installCheck instead of check due to -install_name'd library on Darwin
-  doInstallCheck = stdenv.buildPlatform == stdenv.hostPlatform;
+  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
   installCheckTarget = "check";
 
   meta = with lib; {
