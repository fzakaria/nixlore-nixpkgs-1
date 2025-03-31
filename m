From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xercesc: enable ICU
Date: Mon, 31 Mar 2025 21:50:58 +0000
Message-ID: <395024.patch.3bf6a10fdba0@nixpkgs.nixlore.dev>
In-Reply-To: <395024@nixpkgs.nixlore.dev>
References: <395024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395024/commits/3bf6a10fdba0325ca790114cb0b1a9b3587e7019
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoids "Could not load a local code page transcoder" on macOS
---
 pkgs/by-name/xe/xercesc/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xe/xercesc/package.nix b/pkgs/by-name/xe/xercesc/package.nix
index f6371828525a..608072b4a3ae 100644
--- a/pkgs/by-name/xe/xercesc/package.nix
+++ b/pkgs/by-name/xe/xercesc/package.nix
@@ -3,6 +3,7 @@
   lib,
   fetchurl,
   curl,
+  icu,
 }:
 
 stdenv.mkDerivation rec {
@@ -14,12 +15,16 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-lVXx0G+CmH+7RliGJwVRV0BBT9NLTbatLtdqLcCNO94=";
   };
 
-  buildInputs = [ curl ];
+  buildInputs = [
+    curl
+    icu
+  ];
 
   configureFlags = [
     # Disable SSE2 extensions on platforms for which they are not enabled by default
     "--disable-sse2"
     "--enable-netaccessor-curl"
+    "--enable-transcoder-icu"
   ];
 
   enableParallelBuilding = true;
