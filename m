From: "Reno Dakota" <170618376+paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.example-robot-data: fix strict deps
Date: Tue, 13 Aug 2024 01:26:16 +0000
Message-ID: <334270.patch.a041a771275e@nixpkgs.nixlore.dev>
In-Reply-To: <334270@nixpkgs.nixlore.dev>
References: <334270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334270/commits/a041a771275ea31564ba0c1d0218ee6f5bc71e8a
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add python to nativeBuildInputs to fix build
---
 pkgs/development/libraries/example-robot-data/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/example-robot-data/default.nix b/pkgs/development/libraries/example-robot-data/default.nix
index 67e1de59891d..d4211be982ef 100644
--- a/pkgs/development/libraries/example-robot-data/default.nix
+++ b/pkgs/development/libraries/example-robot-data/default.nix
@@ -33,6 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+  ] ++ lib.optionals pythonSupport [
+    python3Packages.python
   ];
 
   buildInputs = lib.optionals pythonSupport [
