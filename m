From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.notebook: fix on aarch64-linux
Date: Tue, 29 Apr 2025 12:56:14 +0000
Message-ID: <402817.patch.d26538f07f8a@nixpkgs.nixlore.dev>
In-Reply-To: <402817@nixpkgs.nixlore.dev>
References: <402817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402817/commits/d26538f07f8ae0fea479a85da7fd9b2311bd3c73
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/notebook/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/notebook/default.nix b/pkgs/development/python-modules/notebook/default.nix
index 46143c1f8ce5..84720c86da2a 100644
--- a/pkgs/development/python-modules/notebook/default.nix
+++ b/pkgs/development/python-modules/notebook/default.nix
@@ -1,9 +1,11 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   nodejs,
   yarn-berry_3,
+  distutils,
   hatch-jupyter-builder,
   hatchling,
   jupyter-server,
@@ -35,7 +37,7 @@ buildPythonPackage rec {
   nativeBuildInputs = [
     nodejs
     yarn-berry_3.yarnBerryConfigHook
-  ];
+  ] ++ lib.optional (stdenv.hostPlatform.system == "aarch64-linux") distutils;
 
   missingHashes = ./missing-hashes.json;
 
