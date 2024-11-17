From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opendht: 3.2.0 -> 3.2.0-unstable-2025-01-05
Date: Sun, 17 Nov 2024 14:29:25 +0000
Message-ID: <356718.patch.c0d940b21b1a@nixpkgs.nixlore.dev>
In-Reply-To: <356718@nixpkgs.nixlore.dev>
References: <356718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356718/commits/c0d940b21b1aa7e466a86c17d0ba23b56baae6ed
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opendht/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/opendht/default.nix b/pkgs/development/libraries/opendht/default.nix
index e7408ba37e67..42cd4744db02 100644
--- a/pkgs/development/libraries/opendht/default.nix
+++ b/pkgs/development/libraries/opendht/default.nix
@@ -12,22 +12,22 @@
 , libargon2
 , jsoncpp
 , restinio
-, http-parser
+, llhttp
 , openssl
 , fmt
 , enableProxyServerAndClient ? false
 , enablePushNotifications ? false
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "opendht";
-  version = "3.2.0";
+  version = "3.2.0-unstable-2025-01-05";
 
   src = fetchFromGitHub {
     owner = "savoirfairelinux";
     repo = "opendht";
-    rev = "v${version}";
-    hash = "sha256-s172Sj1EvV7Lmnmd+xyKmYF2cDEa8Bot10ovggEsOFg=";
+    rev = "5237f0a3b3eb8965f294de706ad73596569ae1dd";
+    hash = "sha256-qErVKyZQR/asJ8qr0sRDaXZ8jUV7RaSLnJka5baWa7Q=";
   };
 
   nativeBuildInputs = [
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
   ] ++ lib.optionals enableProxyServerAndClient [
     jsoncpp
     restinio
-    http-parser
+    llhttp
     openssl
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
     Security
