From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zizmor: remove unneeded `openssl` from the `buildInputs`
Date: Tue, 07 Jan 2025 22:59:44 +0000
Message-ID: <371946.patch.bec37a7eea03@nixpkgs.nixlore.dev>
In-Reply-To: <371946@nixpkgs.nixlore.dev>
References: <371946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371946/commits/bec37a7eea036e139199d87acc4ea2dd2e951d88
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zizmor is using RustTLS since https://github.com/woodruffw/zizmor/commit/0abccb48be3a81019d5b778247863d32d8a5d165
so it does not need `openssl`.

Fixes #371940
---
 pkgs/by-name/zi/zizmor/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/zi/zizmor/package.nix b/pkgs/by-name/zi/zizmor/package.nix
index 2237a8a24497..e3565efadf46 100644
--- a/pkgs/by-name/zi/zizmor/package.nix
+++ b/pkgs/by-name/zi/zizmor/package.nix
@@ -3,7 +3,6 @@
   fetchFromGitHub,
   rustPlatform,
   pkg-config,
-  openssl,
   testers,
   zizmor,
 }:
@@ -21,8 +20,6 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-imq7ElZcC9E4nDkHaaFiBf8r1VuMtw5zOn9O7EzIPkQ=";
 
-  buildInputs = [ openssl ];
-
   nativeBuildInputs = [ pkg-config ];
 
   passthru.tests.version = testers.testVersion {
