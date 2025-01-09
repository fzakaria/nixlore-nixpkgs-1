From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zizmor: remove pkg-config dependency
Date: Thu, 09 Jan 2025 00:19:01 +0000
Message-ID: <372248.patch.96c6f435abdc@nixpkgs.nixlore.dev>
In-Reply-To: <372248@nixpkgs.nixlore.dev>
References: <372248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372248/commits/96c6f435abdca0b1d556af22c7533451cc2d7321
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Used to be needed for openssl, but it got removed in #371951
---
 pkgs/by-name/zi/zizmor/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/zi/zizmor/package.nix b/pkgs/by-name/zi/zizmor/package.nix
index 679b060fb7c1..fe93687422a9 100644
--- a/pkgs/by-name/zi/zizmor/package.nix
+++ b/pkgs/by-name/zi/zizmor/package.nix
@@ -2,7 +2,6 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
-  pkg-config,
   testers,
   zizmor,
 }:
@@ -20,8 +19,6 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-feAfHkcLvEdFblehPGtLO01Vl9QpOueuJrpEujlv4qY=";
 
-  nativeBuildInputs = [ pkg-config ];
-
   passthru.tests.version = testers.testVersion {
     package = zizmor;
   };
