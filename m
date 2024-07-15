From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freeradius: replace FTP with HTTPS
Date: Mon, 15 Jul 2024 19:51:07 +0000
Message-ID: <327466.patch.2630b3cfe481@nixpkgs.nixlore.dev>
In-Reply-To: <327466@nixpkgs.nixlore.dev>
References: <327466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327466/commits/2630b3cfe481e0692e7d1080fcd14992ed31f105
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mitigates MITM while downloading new versions without a hash. This is
also the primary URL suggested on https://www.freeradius.org/releases/

Verified hash is identical.
---
 pkgs/servers/freeradius/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/freeradius/default.nix b/pkgs/servers/freeradius/default.nix
index 14967231432f..1227bf59f3af 100644
--- a/pkgs/servers/freeradius/default.nix
+++ b/pkgs/servers/freeradius/default.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   version = "3.2.5";
 
   src = fetchurl {
-    url = "ftp://ftp.freeradius.org/pub/freeradius/freeradius-server-${version}.tar.gz";
+    url = "https://github.com/FreeRADIUS/freeradius-server/releases/download/release_${lib.replaceStrings [ "." ] [ "_" ] version}/freeradius-server-${version}.tar.gz";
     hash = "sha256-HnX1/Blh2YVNHLPGkhYS++K57bjuUIpafL1p8edgcRU=";
   };
 
