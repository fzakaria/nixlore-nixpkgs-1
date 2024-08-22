From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python312Packages.pylance: set buildAndTestSubdir instead of sourceRoot
Date: Thu, 22 Aug 2024 02:08:10 +0000
Message-ID: <336443.patch.96bbd89cf306@nixpkgs.nixlore.dev>
In-Reply-To: <336443@nixpkgs.nixlore.dev>
References: <336443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336443/commits/96bbd89cf30651eb84105c09ebbd0447a7188be5
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylance/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylance/default.nix b/pkgs/development/python-modules/pylance/default.nix
index d0ef5931a2bb..907fd2c82bb5 100644
--- a/pkgs/development/python-modules/pylance/default.nix
+++ b/pkgs/development/python-modules/pylance/default.nix
@@ -30,7 +30,7 @@ buildPythonPackage rec {
     hash = "sha256-zJ6zyS9DNhlJ1wbXHZRtNMDytF/Beh9DDHKB8S9HFwk=";
   };
 
-  sourceRoot = "${src.name}/python";
+  buildAndTestSubdir = "python";
 
   cargoDeps = rustPlatform.importCargoLock { lockFile = ./Cargo.lock; };
 
@@ -77,7 +77,7 @@ buildPythonPackage rec {
   ];
 
   preCheck = ''
-    cd python/tests
+    cd python/python/tests
   '';
 
   disabledTests = [
