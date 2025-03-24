From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] bitbox-bridge: add passthru attributes
Date: Mon, 24 Mar 2025 18:50:40 +0000
Message-ID: <392817.patch.5a66c15a4803@nixpkgs.nixlore.dev>
In-Reply-To: <392817@nixpkgs.nixlore.dev>
References: <392817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392817/commits/5a66c15a48038d26f68b3d39acf54fd0558aec71
X-GitHub-Login: izelnakri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos tests and nix-update-script added

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 pkgs/by-name/bi/bitbox-bridge/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/bi/bitbox-bridge/package.nix b/pkgs/by-name/bi/bitbox-bridge/package.nix
index af62e731b3c9..2d1cec1e76c1 100644
--- a/pkgs/by-name/bi/bitbox-bridge/package.nix
+++ b/pkgs/by-name/bi/bitbox-bridge/package.nix
@@ -5,6 +5,8 @@
   rustPlatform,
   pkg-config,
   libudev-zero,
+  nixosTests,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -41,6 +43,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     install -Dm644 bitbox-bridge/release/linux/hid-digitalbitbox.rules $out/etc/udev/rules.d/50-hid-digitalbitbox.rules
   '';
 
+  passthru = {
+    tests.basic = nixosTests.bitbox-bridge;
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "A bridge service that connects web wallets like Rabby to BitBox02";
     homepage = "https://github.com/BitBoxSwiss/bitbox-bridge";
