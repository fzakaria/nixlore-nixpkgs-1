From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/40] cargo-geiger: use new darwin SDK pattern
Date: Fri, 08 Nov 2024 05:11:02 +0000
Message-ID: <354399.patch.590f8ab39a90@nixpkgs.nixlore.dev>
In-Reply-To: <354399@nixpkgs.nixlore.dev>
References: <354399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354399/commits/590f8ab39a9020bce8d2bd8474251c0c9ae142a4
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-geiger/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-geiger/package.nix b/pkgs/by-name/ca/cargo-geiger/package.nix
index 7fc493bf3bc4..702f93955c7c 100644
--- a/pkgs/by-name/ca/cargo-geiger/package.nix
+++ b/pkgs/by-name/ca/cargo-geiger/package.nix
@@ -4,9 +4,6 @@
 , rustPlatform
 , pkg-config
 , openssl
-  # darwin dependencies
-, darwin
-, libiconv
 , curl
 }:
 
@@ -32,8 +29,7 @@ rustPlatform.buildRustPackage rec {
     ./allow-warnings.patch
   ];
 
-  buildInputs = [ curl openssl ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin (with darwin.apple_sdk.frameworks; [ CoreFoundation Security libiconv ]);
+  buildInputs = [ curl openssl ];
   nativeBuildInputs = [ pkg-config ];
 
   # skip tests with networking or other failures
