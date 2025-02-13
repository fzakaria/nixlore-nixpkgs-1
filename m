From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] bird2: fetch src url via https
Date: Thu, 13 Feb 2025 19:03:07 +0000
Message-ID: <381838.patch.bfa445d55b45@nixpkgs.nixlore.dev>
In-Reply-To: <381838@nixpkgs.nixlore.dev>
References: <381838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381838/commits/bfa445d55b45d7b865b459139c519c3bfd5c6fed
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit daeb10e515ec7d0945c18d33ef67fbe95d88bd7a)
---
 pkgs/by-name/bi/bird2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bird2/package.nix b/pkgs/by-name/bi/bird2/package.nix
index 238af5251a96..5d28f0add04c 100644
--- a/pkgs/by-name/bi/bird2/package.nix
+++ b/pkgs/by-name/bi/bird2/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   version = "2.16.1";
 
   src = fetchurl {
-    url = "ftp://bird.network.cz/pub/bird/${pname}-${version}.tar.gz";
+    url = "https://bird.network.cz/download/bird-${version}.tar.gz";
     hash = "sha256-9uWcvMrKYmaK6gIGhyS9QnuexEnH4PD8VoFQOYjHNbQ=";
   };
 
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     changelog = "https://gitlab.nic.cz/labs/bird/-/blob/v${version}/NEWS";
     description = "BIRD Internet Routing Daemon";
-    homepage = "http://bird.network.cz";
+    homepage = "https://bird.network.cz";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ herbetom ];
     platforms = platforms.linux;
