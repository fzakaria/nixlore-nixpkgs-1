From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] openpgp-card-tools: use new darwin sdk pattern
Date: Wed, 04 Dec 2024 15:02:38 +0000
Message-ID: <361784.patch.5df80e9ff9a6@nixpkgs.nixlore.dev>
In-Reply-To: <361784@nixpkgs.nixlore.dev>
References: <361784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361784/commits/5df80e9ff9a65cce3cd0f9adb432dfd3cd9f0a25
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6b7f41b403569812de6668fae5c1098a8725a2ea)
---
 pkgs/by-name/op/openpgp-card-tools/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/openpgp-card-tools/package.nix b/pkgs/by-name/op/openpgp-card-tools/package.nix
index 08f64ba4547a..f58d31470029 100644
--- a/pkgs/by-name/op/openpgp-card-tools/package.nix
+++ b/pkgs/by-name/op/openpgp-card-tools/package.nix
@@ -8,7 +8,6 @@
 , dbus
 , testers
 , openpgp-card-tools
-, darwin
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -27,10 +26,7 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [ installShellFiles pkg-config rustPlatform.bindgenHook ];
 
-  buildInputs = [ pcsclite dbus ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.apple_sdk.frameworks.PCSC
-    darwin.apple_sdk.frameworks.Security
-  ];
+  buildInputs = [ pcsclite dbus ];
 
   passthru = {
     tests.version = testers.testVersion {
