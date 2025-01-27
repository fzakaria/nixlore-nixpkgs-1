From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyhepmc: use default CMAKE_BUILD_PARALLEL_LEVEL
Date: Mon, 27 Jan 2025 02:20:56 +0000
Message-ID: <377192.patch.5d3a18acc1f7@nixpkgs.nixlore.dev>
In-Reply-To: <377192@nixpkgs.nixlore.dev>
References: <377192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377192/commits/5d3a18acc1f71ab276fdea69c743fddd6b9af39e
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyhepmc/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyhepmc/default.nix b/pkgs/development/python-modules/pyhepmc/default.nix
index 427d9ecabeba..44ee5b78be85 100644
--- a/pkgs/development/python-modules/pyhepmc/default.nix
+++ b/pkgs/development/python-modules/pyhepmc/default.nix
@@ -43,10 +43,6 @@ buildPythonPackage rec {
 
   CMAKE_ARGS = [ "-DEXTERNAL_PYBIND11=ON" ];
 
-  preBuild = ''
-    export CMAKE_BUILD_PARALLEL_LEVEL="$NIX_BUILD_CORES"
-  '';
-
   nativeCheckInputs = [
     graphviz
     pytestCheckHook
