From: "atagen" <atagen@boss.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sirula: 1.0.0-unstable -> 1.1.0
Date: Wed, 08 Jan 2025 01:15:13 +0000
Message-ID: <371977.patch.21da4a7f0eb5@nixpkgs.nixlore.dev>
In-Reply-To: <371977@nixpkgs.nixlore.dev>
References: <371977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371977/commits/21da4a7f0eb55467ff5887e3d0e258d26deab16d
X-GitHub-Login: atagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update to 1.1.0, switch to useFetchCargoVendor, fix lib antipatterns
---
 pkgs/by-name/si/sirula/package.nix | 22 +++++++++-------------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/si/sirula/package.nix b/pkgs/by-name/si/sirula/package.nix
index 0088cd00b1ba..abdef781f0a9 100644
--- a/pkgs/by-name/si/sirula/package.nix
+++ b/pkgs/by-name/si/sirula/package.nix
@@ -9,21 +9,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "sirula";
-  version = "1.0.0-unstable-2023-09-02";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "DorianRudolph";
-    repo = pname;
-    rev = "b15efe85ef1fe50849a33e5919d53d05f4f66090";
-    hash = "sha256-S0WbqY49nKaBUMWfgDKZxFLJuk7uFcnTfV8s86V0Zxs=";
+    repo = "sirula";
+    tag = "v${version}";
+    hash = "sha256-rBaH2cIIaRoaw8Os60s4MknZywzDuGLagJiAvEYU4m8=";
   };
 
-  cargoLock = {
-    lockFile = ./Cargo.lock;
-    outputHashes = {
-      "osstrtools-0.2.2" = "sha256-Co4pcikfN4vtIVK7ZsRGCWMAhMJWNNVZe/AdN1nMlmQ=";
-    };
-  };
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-7trHMGTWtf4IT7efyKIXM7n4x6j7n2V3I7ZXSSwvzys=";
 
   nativeBuildInputs = [ pkg-config ];
 
@@ -32,11 +28,11 @@ rustPlatform.buildRustPackage rec {
     gtk-layer-shell
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Simple app launcher for wayland written in rust";
     homepage = "https://github.com/DorianRudolph/sirula";
-    license = with licenses; [ gpl3Plus ];
+    license = [ lib.licenses.gpl3Plus ];
     maintainers = [ ];
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
   };
 }
