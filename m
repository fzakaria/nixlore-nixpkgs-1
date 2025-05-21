From: "Fiona Behrens" <me@kloenk.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitrs: add libz on darwin
Date: Wed, 21 May 2025 12:21:26 +0000
Message-ID: <409395.patch.b3af4ac5867a@nixpkgs.nixlore.dev>
In-Reply-To: <409395@nixpkgs.nixlore.dev>
References: <409395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409395/commits/b3af4ac5867a94f1a9e606e41ccf883f949eead6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fac152987b4533b1a45fa28ec32564f5e208ccd9)
---
 pkgs/by-name/gi/gitrs/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gi/gitrs/package.nix b/pkgs/by-name/gi/gitrs/package.nix
index 9e3de5731e9f..d4155f294a13 100644
--- a/pkgs/by-name/gi/gitrs/package.nix
+++ b/pkgs/by-name/gi/gitrs/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   libiconv,
   rustPlatform,
+  libz,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -30,6 +31,7 @@ rustPlatform.buildRustPackage rec {
     [ openssl.dev ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       libiconv
+      libz
     ];
 
   meta = with lib; {
