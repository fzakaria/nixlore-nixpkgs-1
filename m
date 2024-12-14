From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iproute2mac: use finalAttrs
Date: Sat, 14 Dec 2024 10:46:32 +0000
Message-ID: <365157.patch.ca2e1f021268@nixpkgs.nixlore.dev>
In-Reply-To: <365157@nixpkgs.nixlore.dev>
References: <365157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365157/commits/ca2e1f021268593fedc7afcd070d56c85cfb5c70
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/iproute2mac/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ip/iproute2mac/package.nix b/pkgs/by-name/ip/iproute2mac/package.nix
index 8149580703c8..a6c5003492a5 100644
--- a/pkgs/by-name/ip/iproute2mac/package.nix
+++ b/pkgs/by-name/ip/iproute2mac/package.nix
@@ -7,14 +7,14 @@
   python3,
 }:
 
-stdenv.mkDerivation rec {
-  version = "1.5.4";
+stdenv.mkDerivation (finalAttrs: {
   pname = "iproute2mac";
+  version = "1.5.4";
 
   src = fetchFromGitHub {
     owner = "brona";
     repo = "iproute2mac";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-hmSqJ2gc0DOXUuFrp1ZG8usjFdo07zjV/1JLs5r/E04=";
   };
 
@@ -52,4 +52,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ jiegec ];
     platforms = lib.platforms.darwin;
   };
-}
+})
