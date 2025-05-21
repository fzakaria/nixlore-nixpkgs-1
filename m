From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amnezia-vpn: 4.8.6.0 -> 4.8.7.2
Date: Wed, 21 May 2025 01:38:21 +0000
Message-ID: <409251.patch.c496484d84a5@nixpkgs.nixlore.dev>
In-Reply-To: <409251@nixpkgs.nixlore.dev>
References: <409251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409251/commits/c496484d84a5da36a73ad85c5daeeaf7059455b5
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/amnezia-vpn/amnezia-client/releases/tag/4.8.7.0
https://github.com/amnezia-vpn/amnezia-client/releases/tag/4.8.7.1
https://github.com/amnezia-vpn/amnezia-client/releases/tag/4.8.7.2

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/by-name/am/amnezia-vpn/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/am/amnezia-vpn/package.nix b/pkgs/by-name/am/amnezia-vpn/package.nix
index aae7e13c13af..c2dbb9dd8a59 100644
--- a/pkgs/by-name/am/amnezia-vpn/package.nix
+++ b/pkgs/by-name/am/amnezia-vpn/package.nix
@@ -55,25 +55,16 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "amnezia-vpn";
-  version = "4.8.6.0";
+  version = "4.8.7.2";
 
   src = fetchFromGitHub {
     owner = "amnezia-vpn";
     repo = "amnezia-client";
     tag = finalAttrs.version;
-    hash = "sha256-WQbay3dtGNPPpcK1O7bfs/HKO4ytfmQo60firU/9o28=";
+    hash = "sha256-HooQ1ITaIkUya+ioG8Mtr0xiZpYmS3Ed0YAQbm7BS0s=";
     fetchSubmodules = true;
   };
 
-  # Temporary patch header file to fix build with QT 6.9
-  patches = [
-    (fetchpatch {
-      name = "add-missing-include.patch";
-      url = "https://github.com/amnezia-vpn/amnezia-client/commit/c44ce0d77cc3acdf1de48a12459a1a821d404a1c.patch";
-      hash = "sha256-Q6UMD8PlKAcI6zNolT5+cULECnxNrYrD7cifvNg1ZrY=";
-    })
-  ];
-
   postPatch =
     ''
       substituteInPlace client/platforms/linux/daemon/wireguardutilslinux.cpp \
