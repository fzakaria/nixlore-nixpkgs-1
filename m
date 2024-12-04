From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] ostree-rs-ext: use new darwin sdk pattern
Date: Wed, 04 Dec 2024 15:02:40 +0000
Message-ID: <361784.patch.d93c443f896f@nixpkgs.nixlore.dev>
In-Reply-To: <361784@nixpkgs.nixlore.dev>
References: <361784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361784/commits/d93c443f896f4f9d2e34b629f51444b693508edc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 14aee1533f32ec9711a6fca947fb90e92a5476a3)
---
 pkgs/by-name/os/ostree-rs-ext/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/os/ostree-rs-ext/package.nix b/pkgs/by-name/os/ostree-rs-ext/package.nix
index ece63fe6768a..542dfd11cfcf 100644
--- a/pkgs/by-name/os/ostree-rs-ext/package.nix
+++ b/pkgs/by-name/os/ostree-rs-ext/package.nix
@@ -8,7 +8,6 @@
 , zlib
 , ostree
 , stdenv
-, darwin
 , util-linux
 , skopeo
 , gnutar
@@ -44,9 +43,6 @@ rustPlatform.buildRustPackage rec {
     openssl
     zlib
     ostree
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.apple_sdk.frameworks.CoreFoundation
-    darwin.apple_sdk.frameworks.Security
   ];
 
   checkFlags = [
