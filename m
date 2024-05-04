From: "Mark Rijckenberg" <markrijckenberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eid-mw: replace libbeidpkcs11.so with opensc-pkcs11.so library
Date: Sat, 04 May 2024 18:15:51 +0000
Message-ID: <309085.patch.a07ecee22b70@nixpkgs.nixlore.dev>
In-Reply-To: <309085@nixpkgs.nixlore.dev>
References: <309085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309085/commits/a07ecee22b70fc4ce2d33c94d690c5ebdddb1bd3
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To solve following issues:
https://github.com/ValveSoftware/steam-runtime/issues/667#issuecomment-2093093716

https://github.com/NixOS/nixpkgs/issues/298662
---
 pkgs/tools/security/eid-mw/default.nix  | 3 ++-
 pkgs/tools/security/eid-mw/eid-nssdb.in | 2 +-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/eid-mw/default.nix b/pkgs/tools/security/eid-mw/default.nix
index 851e6f578db6..62909e260f49 100644
--- a/pkgs/tools/security/eid-mw/default.nix
+++ b/pkgs/tools/security/eid-mw/default.nix
@@ -13,6 +13,7 @@
 , libproxy
 , libxml2
 , nssTools
+, opensc
 , openssl
 , p11-kit
 , pcsclite
@@ -38,7 +39,7 @@ stdenv.mkDerivation rec {
 
 
   nativeBuildInputs = [ wrapGAppsHook3 autoreconfHook autoconf-archive pkg-config makeWrapper ];
-  buildInputs = [ curl gtk3 libassuan libbsd libproxy libxml2 openssl p11-kit pcsclite ];
+  buildInputs = [ curl gtk3 libassuan libbsd libproxy libxml2 opensc openssl p11-kit pcsclite ];
 
   preConfigure = ''
     mkdir openssl
diff --git a/pkgs/tools/security/eid-mw/eid-nssdb.in b/pkgs/tools/security/eid-mw/eid-nssdb.in
index 636b4c1ee118..71e2a34b9e8c 100644
--- a/pkgs/tools/security/eid-mw/eid-nssdb.in
+++ b/pkgs/tools/security/eid-mw/eid-nssdb.in
@@ -3,7 +3,7 @@
 rootdb="/etc/pki/nssdb"
 userdb="$HOME/.pki/nssdb"
 dbentry="Belgium eID"
-libfile="/run/current-system/sw/lib/libbeidpkcs11.so"
+libfile="/run/current-system/sw/lib/opensc-pkcs11.so"
 
 dbdir="$userdb"
 
