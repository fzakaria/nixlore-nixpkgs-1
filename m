From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] anki-sync-server: use new darwin sdk pattern, format with nixfmt
Date: Thu, 28 Nov 2024 15:58:12 +0000
Message-ID: <359878.patch.3f7d6de841ca@nixpkgs.nixlore.dev>
In-Reply-To: <359878@nixpkgs.nixlore.dev>
References: <359878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359878/commits/3f7d6de841ca6a3f00c5866771c013a064efd400
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/anki/sync-server.nix | 30 ++++++++++++++----------------
 1 file changed, 14 insertions(+), 16 deletions(-)

diff --git a/pkgs/games/anki/sync-server.nix b/pkgs/games/anki/sync-server.nix
index 6ef2c3279b81..a312887f5d27 100644
--- a/pkgs/games/anki/sync-server.nix
+++ b/pkgs/games/anki/sync-server.nix
@@ -1,12 +1,11 @@
-{ lib
-, stdenv
-, rustPlatform
-, anki
-, darwin
-
-, openssl
-, pkg-config
-, buildPackages
+{
+  lib,
+  rustPlatform,
+  anki,
+
+  openssl,
+  pkg-config,
+  buildPackages,
 }:
 
 rustPlatform.buildRustPackage {
@@ -30,22 +29,21 @@ rustPlatform.buildRustPackage {
     "--skip=scheduler::answering::test::state_application"
   ];
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+  ];
 
   buildInputs = [
     openssl
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.apple_sdk.frameworks.Security
-    darwin.apple_sdk.frameworks.SystemConfiguration
   ];
 
   env.PROTOC = lib.getExe buildPackages.protobuf;
 
-  meta = with lib; {
+  meta = {
     description = "Standalone official anki sync server";
     homepage = "https://apps.ankiweb.net";
-    license = with licenses; [ agpl3Plus ];
-    maintainers = with maintainers; [ martinetd ];
+    license = with lib.licenses; [ agpl3Plus ];
+    maintainers = with lib.maintainers; [ martinetd ];
     mainProgram = "anki-sync-server";
   };
 }
