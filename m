From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.numcodecs: avoid bash eval in pytestFlagsArray
Date: Fri, 01 Nov 2024 20:22:51 +0000
Message-ID: <352976.patch.6af5508cbc48@nixpkgs.nixlore.dev>
In-Reply-To: <352976@nixpkgs.nixlore.dev>
References: <352976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352976/commits/6af5508cbc487e236b00384613ac54c81301daa5
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can just cd to $out to let the tests run from that folder
automatically. Additionally we get better test output, because the
/nix/store component is missing from file names.
---
 pkgs/development/python-modules/numcodecs/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/numcodecs/default.nix b/pkgs/development/python-modules/numcodecs/default.nix
index 403d5ea16051..e7d2a690f140 100644
--- a/pkgs/development/python-modules/numcodecs/default.nix
+++ b/pkgs/development/python-modules/numcodecs/default.nix
@@ -58,7 +58,8 @@ buildPythonPackage rec {
   ];
 
   # https://github.com/NixOS/nixpkgs/issues/255262
-  pytestFlagsArray = [ "$out/${python.sitePackages}/numcodecs" ];
+  preCheck = "pushd $out";
+  postCheck = "popd";
 
   meta = {
     homepage = "https://github.com/zarr-developers/numcodecs";
