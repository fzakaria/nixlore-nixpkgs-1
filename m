From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.watchfiles: 0.22.0 -> 0.23.0
Date: Thu, 08 Aug 2024 18:23:54 +0000
Message-ID: <333277.patch.b0d84318d38b@nixpkgs.nixlore.dev>
In-Reply-To: <333277@nixpkgs.nixlore.dev>
References: <333277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333277/commits/b0d84318d38b8d51fe18d05903e42c4b1fbeea08
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/samuelcolvin/watchfiles/releases/tag/v0.24.0
---
 .../python-modules/watchfiles/default.nix     | 23 ++++++++++---------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/watchfiles/default.nix b/pkgs/development/python-modules/watchfiles/default.nix
index 22cd171afae5..2521ed53e892 100644
--- a/pkgs/development/python-modules/watchfiles/default.nix
+++ b/pkgs/development/python-modules/watchfiles/default.nix
@@ -18,24 +18,28 @@
 
 buildPythonPackage rec {
   pname = "watchfiles";
-  version = "0.22.0";
-  format = "pyproject";
+  version = "0.23.0";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "samuelcolvin";
-    repo = pname;
+    repo = "watchfiles";
     rev = "refs/tags/v${version}";
-    hash = "sha256-TtRSRgtMOqsnhdvsic3lg33xlA+r/DcYHlzewSOu/44=";
+    hash = "sha256-kFScg3pkOD0gASRtfXSfwZxyW/XvW9x0zgMn0AQek4A=";
   };
 
   cargoDeps = rustPlatform.fetchCargoTarball {
     inherit src;
     name = "${pname}-${version}";
-    hash = "sha256-n9yN/VRNQWCxh+BoliIMkKqJC51inpB9DQ9WtqR4oA0=";
+    hash = "sha256-fg+uH/ATjIW67er7yZJLpnKOWremd+cPt5ksSAjv9xY=";
   };
 
+  postPatch = ''
+    sed -i "/^requires-python =.*/a version = '${version}'" pyproject.toml
+  '';
+
   buildInputs = lib.optionals stdenv.isDarwin [
     CoreServices
     libiconv
@@ -48,7 +52,7 @@ buildPythonPackage rec {
     rustc
   ];
 
-  propagatedBuildInputs = [ anyio ];
+  dependencies = [ anyio ];
 
   # Tests need these permissions in order to use the FSEvents API on macOS.
   sandboxProfile = ''
@@ -62,10 +66,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  postPatch = ''
-    sed -i "/^requires-python =.*/a version = '${version}'" pyproject.toml
-  '';
-
   preCheck = ''
     rm -rf watchfiles
   '';
@@ -79,9 +79,10 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "File watching and code reload";
-    mainProgram = "watchfiles";
     homepage = "https://watchfiles.helpmanual.io/";
+    changelog = "https://github.com/samuelcolvin/watchfiles/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
+    mainProgram = "watchfiles";
   };
 }
