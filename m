From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/36] crocoddyl: use pythonImportsCheckHook
Date: Wed, 18 Sep 2024 08:12:12 +0000
Message-ID: <342751.patch.5c9dd453f88a@nixpkgs.nixlore.dev>
In-Reply-To: <342751@nixpkgs.nixlore.dev>
References: <342751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342751/commits/5c9dd453f88acc4b731ac653d67873a83cd28f32
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/crocoddyl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/crocoddyl/default.nix b/pkgs/development/libraries/crocoddyl/default.nix
index 046a6a014d1a..ac6efdc90c89 100644
--- a/pkgs/development/libraries/crocoddyl/default.nix
+++ b/pkgs/development/libraries/crocoddyl/default.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
   ] ++ lib.optionals pythonSupport [
     python3Packages.python
+    python3Packages.pythonImportsCheckHook
   ];
 
   propagatedBuildInputs = lib.optionals (!pythonSupport) [
