From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ntpd-rs: migrate to new darwin sdk pattern
Date: Mon, 16 Dec 2024 10:00:43 +0000
Message-ID: <365556.patch.11da4f30a081@nixpkgs.nixlore.dev>
In-Reply-To: <365556@nixpkgs.nixlore.dev>
References: <365556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365556/commits/11da4f30a08130cf748cd1dea730d02c92ed6b09
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntpd-rs/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/nt/ntpd-rs/package.nix b/pkgs/by-name/nt/ntpd-rs/package.nix
index c93904180807..87aea07c6e98 100644
--- a/pkgs/by-name/nt/ntpd-rs/package.nix
+++ b/pkgs/by-name/nt/ntpd-rs/package.nix
@@ -3,9 +3,9 @@
   stdenv,
   rustPlatform,
   fetchFromGitHub,
+  apple-sdk_11,
   ntpd-rs,
   installShellFiles,
-  darwin,
   pandoc,
   nixosTests,
   nix-update-script,
@@ -25,9 +25,8 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-ZB18YbCdJpuu7qTXdHgs2IgDCoc3Hs/aDn4dzXmKI8c=";
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.apple_sdk_11_0.frameworks.Security
-  ];
+  buildInputs = lib.optional stdenv.hostPlatform.isDarwin apple-sdk_11;
+
   nativeBuildInputs = [
     pandoc
     installShellFiles
