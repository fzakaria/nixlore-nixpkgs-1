From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] mautrix-signal: fix darwin build
Date: Fri, 28 Feb 2025 01:56:23 +0000
Message-ID: <385695.patch.839976e628a5@nixpkgs.nixlore.dev>
In-Reply-To: <385695@nixpkgs.nixlore.dev>
References: <385695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385695/commits/839976e628a527cacc4101d762aa646104075fe9
X-GitHub-Login: c4lliope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 31924d36b6b62e059a83b84b8c88110e836a8d81)
---
 pkgs/by-name/li/libsignal-ffi/package.nix | 2 +-
 pkgs/servers/mautrix-signal/default.nix   | 7 +++++--
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libsignal-ffi/package.nix b/pkgs/by-name/li/libsignal-ffi/package.nix
index 7b9cc44a430e..441622494ecd 100644
--- a/pkgs/by-name/li/libsignal-ffi/package.nix
+++ b/pkgs/by-name/li/libsignal-ffi/package.nix
@@ -40,7 +40,7 @@ rustPlatform.buildRustPackage rec {
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ xcodebuild ];
 
   env.BORING_BSSL_PATH = "${boringssl-wrapper}";
-  env.NIX_LDFLAGS = "-lstdc++";
+  env.NIX_LDFLAGS = if stdenv.hostPlatform.isDarwin then "-lc++" else "-lstdc++";
 
   useFetchCargoVendor = true;
   cargoHash = "sha256-a3Xb37gFs7GWk8/9cFdaC9tsYCv/MQGJ78r5YCQ0DOo=";
diff --git a/pkgs/servers/mautrix-signal/default.nix b/pkgs/servers/mautrix-signal/default.nix
index 5c0f89638dc4..2559b4f1f47d 100644
--- a/pkgs/servers/mautrix-signal/default.nix
+++ b/pkgs/servers/mautrix-signal/default.nix
@@ -14,6 +14,9 @@
   withGoolm ? false,
 }:
 
+let
+  cppStdLib = if stdenv.hostPlatform.isDarwin then "-lc++" else "-lstdc++";
+in
 buildGoModule rec {
   pname = "mautrix-signal";
   version = "0.8.0";
@@ -36,7 +39,7 @@ buildGoModule rec {
 
   tags = lib.optional withGoolm "goolm";
 
-  CGO_LDFLAGS = lib.optional withGoolm [ "-lstdc++" ];
+  CGO_LDFLAGS = lib.optional withGoolm [ cppStdLib ];
 
   vendorHash = "sha256-nulCcnnQD3cgk4ntWeUwY/+izTxhJCLV0XJRx1h8emY=";
 
@@ -48,7 +51,7 @@ buildGoModule rec {
     ''
     + (lib.optionalString (!withGoolm) ''
       # When using libolm, the tests need explicit linking to libstdc++
-      export CGO_LDFLAGS="-lstdc++"
+      export CGO_LDFLAGS="${cppStdLib}"
     '');
 
   postCheck = ''
