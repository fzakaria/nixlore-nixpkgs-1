From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] ostree-rs-ext: use new darwin sdk pattern
Date: Fri, 22 Nov 2024 22:27:42 +0000
Message-ID: <358263.patch.14aee1533f32@nixpkgs.nixlore.dev>
In-Reply-To: <358263@nixpkgs.nixlore.dev>
References: <358263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358263/commits/14aee1533f32ec9711a6fca947fb90e92a5476a3
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
