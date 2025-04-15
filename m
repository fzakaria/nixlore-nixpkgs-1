From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] colobot-data: modernize
Date: Tue, 15 Apr 2025 11:05:40 +0000
Message-ID: <398836.patch.29a46e30da61@nixpkgs.nixlore.dev>
In-Reply-To: <398836@nixpkgs.nixlore.dev>
References: <398836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398836/commits/29a46e30da6130ad620517dc55bc3319a71e5848
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/colobot/data.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/co/colobot/data.nix b/pkgs/by-name/co/colobot/data.nix
index d2fcedee561d..cf538fcda729 100644
--- a/pkgs/by-name/co/colobot/data.nix
+++ b/pkgs/by-name/co/colobot/data.nix
@@ -10,15 +10,15 @@
   python3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "colobot-data";
   version = "0.2.0-alpha";
 
   src = fetchFromGitHub {
     owner = "colobot";
     repo = "colobot-data";
-    rev = "colobot-gold-${version}";
-    sha256 = "sha256-yzIbAzrGsDe6hO0GHF9gjnj7IE8B7+5LDbvjZi4Wtms=";
+    tag = "colobot-gold-${finalAttrs.version}";
+    hash = "sha256-yzIbAzrGsDe6hO0GHF9gjnj7IE8B7+5LDbvjZi4Wtms=";
   };
 
   nativeBuildInputs = [
@@ -45,11 +45,11 @@ stdenv.mkDerivation rec {
     cd localSrc
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://colobot.info/";
     description = "Game data for colobot";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ freezeboy ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ freezeboy ];
+    platforms = lib.platforms.linux;
   };
-}
+})
