From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pies: 1.3 -> 1.8
Date: Tue, 18 Mar 2025 14:13:01 +0000
Message-ID: <390968.patch.368db995f3a5@nixpkgs.nixlore.dev>
In-Reply-To: <390968@nixpkgs.nixlore.dev>
References: <390968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390968/commits/368db995f3a51a79133960ac2b289d8f189eced7
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pies/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pies/package.nix b/pkgs/by-name/pi/pies/package.nix
index 82000339d5ba..c544583ae473 100644
--- a/pkgs/by-name/pi/pies/package.nix
+++ b/pkgs/by-name/pi/pies/package.nix
@@ -7,17 +7,19 @@
 
 stdenv.mkDerivation rec {
   pname = "pies";
-  version = "1.3";
+  version = "1.8";
 
   src = fetchurl {
     url = "mirror://gnu/pies/${pname}-${version}.tar.bz2";
-    sha256 = "12r7rjjyibjdj08dvwbp0iflfpzl4s0zhn6cr6zj3hwf9gbzgl1g";
+    hash = "sha256-ZSi00WmC6il4+aSohqFKrKjtp6xFXYE7IIRGVwFmHWw=";
   };
 
   postPatch = ''
     sed -i "19i #include <stdlib.h>" lib/pp.c
   '';
 
+  enableParrallelBuilding = true;
+
   buildInputs = [ libxcrypt ];
 
   configureFlags = [ "--sysconfdir=/etc" ];
