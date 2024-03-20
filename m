From: "cmspam" <charlesmillerspam@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xray: 1.8.7 -> 1.8.9
Date: Wed, 20 Mar 2024 11:45:18 +0000
Message-ID: <297439.patch.054b4ea8751b@nixpkgs.nixlore.dev>
In-Reply-To: <297439@nixpkgs.nixlore.dev>
References: <297439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297439/commits/054b4ea8751b92d3759540139a87f68dbd79f88a
X-GitHub-Login: cmspam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update version of xray to latest 1.8.9
---
 pkgs/tools/networking/xray/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/networking/xray/default.nix b/pkgs/tools/networking/xray/default.nix
index 285b29f22885..cc1480e74b37 100644
--- a/pkgs/tools/networking/xray/default.nix
+++ b/pkgs/tools/networking/xray/default.nix
@@ -1,7 +1,7 @@
 { lib
 , fetchFromGitHub
 , symlinkJoin
-, buildGoModule
+, buildGo122Module
 , makeWrapper
 , nix-update-script
 , v2ray-geoip
@@ -9,18 +9,18 @@
 , assets ? [ v2ray-geoip v2ray-domain-list-community ]
 }:
 
-buildGoModule rec {
+buildGo122Module rec {
   pname = "xray";
-  version = "1.8.7";
+  version = "1.8.9";
 
   src = fetchFromGitHub {
     owner = "XTLS";
     repo = "Xray-core";
     rev = "v${version}";
-    hash = "sha256-yS2DsM9RVAHStoqWVns9GkoYuFS69v7S3uTbRaV9Aog=";
+    hash = "sha256-5ojpbIKus3xJ1TNd7qmV7IBUWKfhhIEIWwNDn0QU6Bo";
   };
 
-  vendorHash = "sha256-HRUUZjc0TcZ/fXTneG/h/m3QyesHL+/Nu1pFqZ3LUDI=";
+  vendorHash = "sha256-TK2bnDhc6ASiPisLZBQBfuoVKgzhYqiYtvPw4LeP1Bw=";
 
   nativeBuildInputs = [ makeWrapper ];
 
