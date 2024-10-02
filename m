From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] screego: fix darwin checkPhase
Date: Wed, 02 Oct 2024 09:20:41 +0000
Message-ID: <345892.patch.401e78d53797@nixpkgs.nixlore.dev>
In-Reply-To: <345892@nixpkgs.nixlore.dev>
References: <345892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345892/commits/401e78d5379775f16fd06e49ab4f98696d0b3f91
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/screego/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sc/screego/package.nix b/pkgs/by-name/sc/screego/package.nix
index dc7a3edd4730..4b1b21f3823a 100644
--- a/pkgs/by-name/sc/screego/package.nix
+++ b/pkgs/by-name/sc/screego/package.nix
@@ -36,6 +36,10 @@ let
       nodejs
     ];
 
+    preConfigure = ''
+      export HOME=$(mktemp -d)
+    '';
+
     installPhase = ''
       cp -r build $out
     '';
@@ -68,6 +72,8 @@ buildGo123Module rec {
     mv $out/bin/server $out/bin/screego
   '';
 
+  __darwinAllowLocalNetworking = true;
+
   meta = with lib; {
     description = "Screen sharing for developers";
     homepage = "https://screego.net";
