From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pies: fix build
Date: Tue, 18 Mar 2025 14:13:00 +0000
Message-ID: <390968.patch.6cfce77ff622@nixpkgs.nixlore.dev>
In-Reply-To: <390968@nixpkgs.nixlore.dev>
References: <390968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390968/commits/6cfce77ff622f5554f3ca6110bad6ab91d8b5d3e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a
---
 pkgs/by-name/pi/pies/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pi/pies/package.nix b/pkgs/by-name/pi/pies/package.nix
index 4d9e858669be..82000339d5ba 100644
--- a/pkgs/by-name/pi/pies/package.nix
+++ b/pkgs/by-name/pi/pies/package.nix
@@ -14,6 +14,10 @@ stdenv.mkDerivation rec {
     sha256 = "12r7rjjyibjdj08dvwbp0iflfpzl4s0zhn6cr6zj3hwf9gbzgl1g";
   };
 
+  postPatch = ''
+    sed -i "19i #include <stdlib.h>" lib/pp.c
+  '';
+
   buildInputs = [ libxcrypt ];
 
   configureFlags = [ "--sysconfdir=/etc" ];
