From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] netdiscover: add changelog to meta
Date: Wed, 26 Mar 2025 15:00:46 +0000
Message-ID: <393405.patch.5145b9b5ec5b@nixpkgs.nixlore.dev>
In-Reply-To: <393405@nixpkgs.nixlore.dev>
References: <393405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393405/commits/5145b9b5ec5bba24a6698397f75e93f13b251e63
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netdiscover/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netdiscover/package.nix b/pkgs/by-name/ne/netdiscover/package.nix
index c84bbbc708e7..9886a73fe65c 100644
--- a/pkgs/by-name/ne/netdiscover/package.nix
+++ b/pkgs/by-name/ne/netdiscover/package.nix
@@ -14,11 +14,12 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "netdiscover-scanner";
     repo = pname;
-    rev = version;
-    sha256 = "sha256-LUM6vl6pohrTW3X9c1FaDE7j9mvMuAiDkFBKWc4KZso=";
+    tag = version;
+    hash = "sha256-LUM6vl6pohrTW3X9c1FaDE7j9mvMuAiDkFBKWc4KZso=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
+
   buildInputs = [
     libpcap
     libnet
@@ -29,6 +30,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Network address discovering tool, developed mainly for those wireless networks without dhcp server, it also works on hub/switched networks";
     homepage = "https://github.com/netdiscover-scanner/netdiscover";
+    changelog = "https://github.com/netdiscover-scanner/netdiscover/releases/tag/${src.tag}";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ vdot0x23 ];
     platforms = platforms.unix;
