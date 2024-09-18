From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/36] example-robot-data: propagate pinocchio
Date: Wed, 18 Sep 2024 08:12:06 +0000
Message-ID: <342751.patch.1e402edf61e7@nixpkgs.nixlore.dev>
In-Reply-To: <342751@nixpkgs.nixlore.dev>
References: <342751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342751/commits/1e402edf61e73d7c77ef57b316a101e76bdb850e
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/example-robot-data/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/example-robot-data/default.nix b/pkgs/development/libraries/example-robot-data/default.nix
index d4211be982ef..39ccda1b6309 100644
--- a/pkgs/development/libraries/example-robot-data/default.nix
+++ b/pkgs/development/libraries/example-robot-data/default.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3Packages.python
   ];
 
-  buildInputs = lib.optionals pythonSupport [
+  propagatedBuildInputs = lib.optionals pythonSupport [
     python3Packages.pinocchio
   ];
 
