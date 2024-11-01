From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] surelog: fix darwin build
Date: Fri, 01 Nov 2024 16:28:45 +0000
Message-ID: <352912.patch.7ed598dcfbf1@nixpkgs.nixlore.dev>
In-Reply-To: <352912@nixpkgs.nixlore.dev>
References: <352912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352912/commits/7ed598dcfbf1703a1bb777008fe874041d99b4aa
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/surelog/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/logic/surelog/default.nix b/pkgs/applications/science/logic/surelog/default.nix
index 0d795611b95a..595a3e168040 100644
--- a/pkgs/applications/science/logic/surelog/default.nix
+++ b/pkgs/applications/science/logic/surelog/default.nix
@@ -12,6 +12,7 @@
 , antlr4
 , capnproto
 , nlohmann_json
+, darwin
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -45,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     capnproto
     antlr4.runtime.cpp
     nlohmann_json
-  ];
+  ] ++ lib.optional stdenv.isDarwin [ darwin.libutil ];
 
   cmakeFlags = [
     "-DSURELOG_USE_HOST_CAPNP=On"
