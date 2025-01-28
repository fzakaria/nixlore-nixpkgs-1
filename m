From: "Kat Inskip" <kat@inskip.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] python3Packages.cpycppyy: remove unnecessary inputs to src
Date: Tue, 28 Jan 2025 10:32:36 +0000
Message-ID: <377524.patch.3c4c61a2e2ee@nixpkgs.nixlore.dev>
In-Reply-To: <377524@nixpkgs.nixlore.dev>
References: <377524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377524/commits/3c4c61a2e2ee09fe941c2fc87d54668b02561431
X-GitHub-Login: kittywitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cpycppyy/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cpycppyy/default.nix b/pkgs/development/python-modules/cpycppyy/default.nix
index db01661a5496..d3b58b9d4ad5 100644
--- a/pkgs/development/python-modules/cpycppyy/default.nix
+++ b/pkgs/development/python-modules/cpycppyy/default.nix
@@ -18,7 +18,6 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    inherit pname version;
     owner = "wlav";
     repo = pname;
     rev = "8bd9d9e10d658a33294a4ba9b2251bf1f9223469";
@@ -55,7 +54,7 @@ buildPythonPackage rec {
   ];
 
   postInstall = ''
-    cmake ../${pname}-${version}
+    cmake ./
     make
     cp libcppyy.so $out/${python3.sitePackages}/
   '';
