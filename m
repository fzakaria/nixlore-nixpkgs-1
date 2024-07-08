From: =?utf-8?q?Lo=C3=AFc_Est=C3=A8ve?= <loic.esteve@ymail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scikit-learn: Remove unused environment variable in build script
Date: Mon, 08 Jul 2024 11:45:47 +0000
Message-ID: <325522.patch.a74d23ffb771@nixpkgs.nixlore.dev>
In-Reply-To: <325522@nixpkgs.nixlore.dev>
References: <325522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325522/commits/a74d23ffb771c691403768f648bfd8a1feab4c12
X-GitHub-Login: lesteve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scikit-learn/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/scikit-learn/default.nix b/pkgs/development/python-modules/scikit-learn/default.nix
index 6766ceca847e..2502006fbae4 100644
--- a/pkgs/development/python-modules/scikit-learn/default.nix
+++ b/pkgs/development/python-modules/scikit-learn/default.nix
@@ -75,10 +75,6 @@ buildPythonPackage rec {
 
   env.LC_ALL = "en_US.UTF-8";
 
-  preBuild = ''
-    export SKLEARN_BUILD_PARALLEL=$NIX_BUILD_CORES
-  '';
-
   # PermissionError: [Errno 1] Operation not permitted: '/nix/nix-installer'
   doCheck = !stdenv.hostPlatform.isDarwin;
 
