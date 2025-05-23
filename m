From: "Fiona Behrens" <me@kloenk.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] akkoma-admin-fe: Fix build for x86_64-darwin
Date: Fri, 23 May 2025 03:19:22 +0000
Message-ID: <410014.patch.6588ff10abf7@nixpkgs.nixlore.dev>
In-Reply-To: <410014@nixpkgs.nixlore.dev>
References: <410014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410014/commits/6588ff10abf7dfc9b5e528116a3611ad6d67689b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add xcodebuild as build dependencies for both darwin platforms as
x86_64 needs it to run xcodebuild

(cherry picked from commit 0047d6e995959dd00505c0c30bdcc0a485e92f52)
---
 pkgs/by-name/ak/akkoma-admin-fe/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ak/akkoma-admin-fe/package.nix b/pkgs/by-name/ak/akkoma-admin-fe/package.nix
index 9bfbd2295f16..e4b47dd374e9 100644
--- a/pkgs/by-name/ak/akkoma-admin-fe/package.nix
+++ b/pkgs/by-name/ak/akkoma-admin-fe/package.nix
@@ -12,6 +12,7 @@
   pkg-config,
   libsass,
   nix-update-script,
+  xcbuild,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -40,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3
     git
     libsass
-  ];
+  ] ++ lib.optional stdenv.isDarwin xcbuild;
 
   configurePhase = ''
     runHook preConfigure
