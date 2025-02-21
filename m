From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] pylode: migrate to pythonRelaxDepsHook
Date: Fri, 21 Feb 2025 17:05:02 +0000
Message-ID: <383991.patch.d5fdf0d7ac80@nixpkgs.nixlore.dev>
In-Reply-To: <383991@nixpkgs.nixlore.dev>
References: <383991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383991/commits/d5fdf0d7ac80c114931356d5c6eea651d8aa0881
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pylode/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/py/pylode/package.nix b/pkgs/by-name/py/pylode/package.nix
index b112dce0e903..46c44ae6f870 100644
--- a/pkgs/by-name/py/pylode/package.nix
+++ b/pkgs/by-name/py/pylode/package.nix
@@ -28,10 +28,7 @@ python3.pkgs.buildPythonApplication rec {
     requests
   ];
 
-  postPatch = ''
-    substituteInPlace requirements.txt \
-      --replace "rdflib==6.0.0" "rdflib"
-  '';
+  pythonRelaxDeps = [ "rdflib" ];
 
   # Path issues with the tests
   doCheck = false;
