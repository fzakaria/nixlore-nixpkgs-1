From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pypy27Packages.kserve.dependencies: fix the eval
Date: Tue, 06 Aug 2024 21:46:48 +0000
Message-ID: <332839.patch.355e6e60d0b1@nixpkgs.nixlore.dev>
In-Reply-To: <332839@nixpkgs.nixlore.dev>
References: <332839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332839/commits/355e6e60d0b1ac5cea6b2d5157cf22e4b31d262a
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails as:

    $ nix build --no-link -f. pypy27Packages.kserve.dependencies
    error:
       error: attribute 'optional-dependencies' missing
       at pkgs/development/python-modules/kserve/default.nix:88:8:
           87|     uvicorn
           88|   ] ++ ray.passthru.optional-dependencies.serve-deps;
             |        ^
           89|
---
 pkgs/development/python-modules/kserve/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/kserve/default.nix b/pkgs/development/python-modules/kserve/default.nix
index bb071fc3f0aa..f4aa517c4ef8 100644
--- a/pkgs/development/python-modules/kserve/default.nix
+++ b/pkgs/development/python-modules/kserve/default.nix
@@ -85,7 +85,7 @@ buildPythonPackage rec {
     tabulate
     timing-asgi
     uvicorn
-  ] ++ ray.passthru.optional-dependencies.serve-deps;
+  ] ++ ray.optional-dependencies.serve-deps;
 
   pythonRelaxDeps = [
     "fastapi"
