From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] anki-sync-server: fix cross compilation
Date: Thu, 28 Nov 2024 15:58:11 +0000
Message-ID: <359878.patch.9dea01228a5a@nixpkgs.nixlore.dev>
In-Reply-To: <359878@nixpkgs.nixlore.dev>
References: <359878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359878/commits/9dea01228a5a1867391dff56e92a64b88d3fd09f
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/anki/sync-server.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/anki/sync-server.nix b/pkgs/games/anki/sync-server.nix
index 0b351ae3ffad..6ef2c3279b81 100644
--- a/pkgs/games/anki/sync-server.nix
+++ b/pkgs/games/anki/sync-server.nix
@@ -6,7 +6,7 @@
 
 , openssl
 , pkg-config
-, protobuf
+, buildPackages
 }:
 
 rustPlatform.buildRustPackage {
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage {
     "--skip=scheduler::answering::test::state_application"
   ];
 
-  nativeBuildInputs = [ protobuf pkg-config ];
+  nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
     openssl
@@ -39,7 +39,7 @@ rustPlatform.buildRustPackage {
     darwin.apple_sdk.frameworks.SystemConfiguration
   ];
 
-  env.PROTOC = lib.getExe protobuf;
+  env.PROTOC = lib.getExe buildPackages.protobuf;
 
   meta = with lib; {
     description = "Standalone official anki sync server";
