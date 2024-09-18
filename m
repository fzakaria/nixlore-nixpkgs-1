From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/36] example-robot-data: use pythonImportsCheckHook
Date: Wed, 18 Sep 2024 08:12:07 +0000
Message-ID: <342751.patch.b94714421b4b@nixpkgs.nixlore.dev>
In-Reply-To: <342751@nixpkgs.nixlore.dev>
References: <342751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342751/commits/b94714421b4bcc18f7d2449c8f56f54e75ae2527
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/example-robot-data/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/example-robot-data/default.nix b/pkgs/development/libraries/example-robot-data/default.nix
index 39ccda1b6309..a67c16cf0a4e 100644
--- a/pkgs/development/libraries/example-robot-data/default.nix
+++ b/pkgs/development/libraries/example-robot-data/default.nix
@@ -35,6 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
   ] ++ lib.optionals pythonSupport [
     python3Packages.python
+    python3Packages.pythonImportsCheckHook
   ];
 
   propagatedBuildInputs = lib.optionals pythonSupport [
