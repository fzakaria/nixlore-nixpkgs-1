From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.skidl: 1.0.0 -> 2.0.1
Date: Sat, 25 Jan 2025 19:25:56 +0000
Message-ID: <376784.patch.660d7d209ad5@nixpkgs.nixlore.dev>
In-Reply-To: <376784@nixpkgs.nixlore.dev>
References: <376784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376784/commits/660d7d209ad5a6e4dc41a11b13ba56c3fd3d61c8
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/skidl/default.nix          | 38 ++++++++++++++-----
 1 file changed, 29 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/skidl/default.nix b/pkgs/development/python-modules/skidl/default.nix
index f7d4a032550b..8f28a964691f 100644
--- a/pkgs/development/python-modules/skidl/default.nix
+++ b/pkgs/development/python-modules/skidl/default.nix
@@ -2,10 +2,12 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  future,
   kinparse,
   pyspice,
   graphviz,
+  sexpdata,
+  nix-update-script,
+  pkgs,
 }:
 
 buildPythonPackage rec {
@@ -14,27 +16,45 @@ buildPythonPackage rec {
   format = "setuptools";
 
   src = fetchFromGitHub {
-    owner = "xesscorp";
-    repo = "skidl";
+    owner = "devbisme";
+    repo = pname;
     tag = version;
-    sha256 = "sha256-EzKtXdQFB6kjaIuCYAsyFPlwmkefb5RJcnpFYCVHHb8=";
+    hash = "sha256-EzKtXdQFB6kjaIuCYAsyFPlwmkefb5RJcnpFYCVHHb8=";
   };
 
   propagatedBuildInputs = [
-    future
-    kinparse
     pyspice
     graphviz
+    kinparse
+    sexpdata
+  ];
+
+  # set path to KiCad symbols
+  KICAD8_SYMBOL_DIR = "${lib.getBin pkgs.kicad.passthru.libraries.symbols}/share/kicad/symbols";
+  makeWrapperArgs = [
+    "--set KICAD8_SYMBOL_DIR ${lib.getBin pkgs.kicad.passthru.libraries.symbols}/share/kicad/symbols"
   ];
 
-  # Checks require availability of the kicad symbol libraries.
-  doCheck = false;
+  doInstallCheck = true;
   pythonImportsCheck = [ "skidl" ];
+  # check needs writes logfiles to the current working directory
+  checkPhase = ''
+    runHook preCheck
+
+    cd $(mktemp -d);
+    # export KICAD8_SYMBOL_DIR="${lib.getBin pkgs.kicad.passthru.libraries.symbols}/share/kicad/symbols"
+    $out/bin/${meta.mainProgram} --version | grep -q "skidl ${version}"
+
+    runHook postCheck
+  '';
+
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Module that extends Python with the ability to design electronic circuits";
     mainProgram = "netlist_to_skidl";
-    homepage = "https://xess.com/skidl/docs/_site/";
+    homepage = "https://devbisme.github.io/skidl/";
+    changelog = "https://github.com/devbisme/skidl/blob/${version}/HISTORY.rst";
     license = licenses.mit;
     maintainers = with maintainers; [ matthuszagh ];
   };
