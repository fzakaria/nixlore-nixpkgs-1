From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] suscan: fix build by adding zlib
Date: Sat, 27 Jul 2024 18:07:16 +0000
Message-ID: <330477.patch.bb01e59debd1@nixpkgs.nixlore.dev>
In-Reply-To: <330477@nixpkgs.nixlore.dev>
References: <330477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330477/commits/bb01e59debd15accb23229325202eec2e6615554
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/suscan/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/radio/suscan/default.nix b/pkgs/applications/radio/suscan/default.nix
index b798c33310ac..62600c440da5 100644
--- a/pkgs/applications/radio/suscan/default.nix
+++ b/pkgs/applications/radio/suscan/default.nix
@@ -9,6 +9,7 @@
 , soapysdr-with-plugins
 , libxml2
 , volk
+, zlib
 }:
 
 stdenv.mkDerivation rec {
@@ -38,6 +39,7 @@ stdenv.mkDerivation rec {
     soapysdr-with-plugins
     libxml2
     volk
+    zlib
   ];
 
   meta = with lib; {
