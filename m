From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/40] cargo-release: replace vendored with system curl in test
Date: Fri, 08 Nov 2024 05:11:13 +0000
Message-ID: <354399.patch.f9276b2f10f9@nixpkgs.nixlore.dev>
In-Reply-To: <354399@nixpkgs.nixlore.dev>
References: <354399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354399/commits/f9276b2f10f9640ad5fd10da11927d12968ac7d1
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The curl-sys crate is only compiled for tests, so the curl dependency
also only needs to exist during tests.
---
 pkgs/by-name/ca/cargo-release/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cargo-release/package.nix b/pkgs/by-name/ca/cargo-release/package.nix
index c818582433a2..1b536cc41532 100644
--- a/pkgs/by-name/ca/cargo-release/package.nix
+++ b/pkgs/by-name/ca/cargo-release/package.nix
@@ -36,7 +36,6 @@ rustPlatform.buildRustPackage rec {
     libgit2
     openssl
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    curl
     darwin.apple_sdk.frameworks.SystemConfiguration
   ];
 
@@ -44,6 +43,10 @@ rustPlatform.buildRustPackage rec {
     git
   ];
 
+  checkInputs = [
+    curl
+  ];
+
   # disable vendored-libgit2 and vendored-openssl
   buildNoDefaultFeatures = true;
 
