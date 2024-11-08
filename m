From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/40] wyvern: replace vendored with system libcurl
Date: Fri, 08 Nov 2024 05:11:05 +0000
Message-ID: <354399.patch.2c8e0bf62836@nixpkgs.nixlore.dev>
In-Reply-To: <354399@nixpkgs.nixlore.dev>
References: <354399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354399/commits/2c8e0bf628368b3811058799d2aa956853e96ccb
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wy/wyvern/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wy/wyvern/package.nix b/pkgs/by-name/wy/wyvern/package.nix
index 5afee81c6c0c..3e1f69dfb0a7 100644
--- a/pkgs/by-name/wy/wyvern/package.nix
+++ b/pkgs/by-name/wy/wyvern/package.nix
@@ -3,6 +3,7 @@
 , rustPlatform
 , cmake
 , pkg-config
+, curl
 , openssl
 }:
 
@@ -20,7 +21,7 @@ rustPlatform.buildRustPackage rec {
   cargoHash = "sha256-cwk8yFt8JrYkYlNUW9n/bgMUA6jyOpG0TSh5C+eERLY=";
 
   nativeBuildInputs = [ cmake pkg-config ];
-  buildInputs = [ openssl ];
+  buildInputs = [ curl openssl ];
 
   meta = with lib; {
     description = "Simple CLI client for installing and maintaining linux GOG games";
