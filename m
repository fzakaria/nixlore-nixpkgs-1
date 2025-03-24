From: "github@ArkieSoft" <wyatt@arkannon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Put alsa-lib into Linux-specific build inputs
Date: Mon, 24 Mar 2025 04:55:54 +0000
Message-ID: <392625.patch.65c6481beb29@nixpkgs.nixlore.dev>
In-Reply-To: <392625@nixpkgs.nixlore.dev>
References: <392625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392625/commits/65c6481beb2952dbd2b1712a1ca7cf6ff3526bab
X-GitHub-Login: ArkieSoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/halloy/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/halloy/package.nix b/pkgs/by-name/ha/halloy/package.nix
index 17c92f3ef323..0fb5c5cdfb80 100644
--- a/pkgs/by-name/ha/halloy/package.nix
+++ b/pkgs/by-name/ha/halloy/package.nix
@@ -38,7 +38,6 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs =
     [
-      alsa-lib
       libxkbcommon
       openssl
       vulkan-loader
@@ -56,7 +55,10 @@ rustPlatform.buildRustPackage rec {
       darwin.apple_sdk.frameworks.QuartzCore
       darwin.apple_sdk.frameworks.Security
     ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ wayland ];
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      wayland
+      alsa-lib
+    ];
 
   desktopItems = [
     (makeDesktopItem {
