From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pypy3Packages.celery.tests: fix the eval
Date: Mon, 30 Jun 2025 20:04:10 +0000
Message-ID: <421336.patch.ef6f34ec9d42@nixpkgs.nixlore.dev>
In-Reply-To: <421336@nixpkgs.nixlore.dev>
References: <421336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421336/commits/ef6f34ec9d429959bda626a25225d52d161451f6
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change test eval vails as:

    $ nix build --no-link -f. pypy3Packages.celery.tests
    error:
       … while evaluating the attribute 'sourcehut'
         at pkgs/development/python-modules/celery/default.nix:122:26:
          121|   passthru.tests = {
          122|     inherit (nixosTests) sourcehut;
             |                          ^
          123|   };

       error: attribute 'sourcehut' missing
       at pkgs/development/python-modules/celery/default.nix:122:26:
          121|   passthru.tests = {
          122|     inherit (nixosTests) sourcehut;
             |                          ^
          123|   };
---
 pkgs/development/python-modules/celery/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/celery/default.nix b/pkgs/development/python-modules/celery/default.nix
index 3c76c588435a..3b3a3f584b05 100644
--- a/pkgs/development/python-modules/celery/default.nix
+++ b/pkgs/development/python-modules/celery/default.nix
@@ -118,10 +118,6 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "celery" ];
 
-  passthru.tests = {
-    inherit (nixosTests) sourcehut;
-  };
-
   meta = with lib; {
     description = "Distributed task queue";
     homepage = "https://github.com/celery/celery/";
