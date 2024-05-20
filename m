From: "Emre YILMAZ" <z@emre.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nginx-rtmp: fixed wrong variable
Date: Mon, 20 May 2024 23:44:13 +0000
Message-ID: <313261.patch.ab512db03080@nixpkgs.nixlore.dev>
In-Reply-To: <313261@nixpkgs.nixlore.dev>
References: <313261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313261/commits/ab512db03080fce41a4a46f82e513aa801daf091
X-GitHub-Login: delirehberi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Emre YILMAZ <z@emre.xyz>
---
 pkgs/by-name/ng/nginx-rtmp/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ng/nginx-rtmp/package.nix b/pkgs/by-name/ng/nginx-rtmp/package.nix
index dcc735a9e5b8..48b57e345682 100644
--- a/pkgs/by-name/ng/nginx-rtmp/package.nix
+++ b/pkgs/by-name/ng/nginx-rtmp/package.nix
@@ -4,10 +4,11 @@ fetchurl,
 openssl,
 pcre,
 zlib,
-libxcrypt
+libxcrypt,
+stdenv
 }:
 
-pkgs.stdenv.mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "nginx-rtmp";
   version = "1.21.4";  # Set the desired Nginx version
 
