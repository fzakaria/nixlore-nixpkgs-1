From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] piston-cli: 1.4.3 -> 1.5.0, tweak, fetchFromGitHub, versionCheckHook
Date: Sat, 04 Jan 2025 17:01:22 +0000
Message-ID: <370904.patch.cde58d04b20d@nixpkgs.nixlore.dev>
In-Reply-To: <370904@nixpkgs.nixlore.dev>
References: <370904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370904/commits/cde58d04b20daee17f24442251c9e8ced4ddbc73
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/pi/piston-cli/package.nix | 57 +++++++++++++++++---------
 1 file changed, 37 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/pi/piston-cli/package.nix b/pkgs/by-name/pi/piston-cli/package.nix
index f5ac2cf200b6..3039279a3e64 100644
--- a/pkgs/by-name/pi/piston-cli/package.nix
+++ b/pkgs/by-name/pi/piston-cli/package.nix
@@ -1,49 +1,66 @@
 {
-  stdenv,
   lib,
   python3Packages,
-  fetchPypi,
+  fetchFromGitHub,
+  versionCheckHook,
+  gitUpdater,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "piston-cli";
-  version = "1.4.3";
-  format = "pyproject";
+  version = "1.5.0";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "qvDGVJcaMXUajdUQWl4W1dost8k0PsS9XX/o8uQrtfY=";
+  src = fetchFromGitHub {
+    owner = "Shivansh-007";
+    repo = "piston-cli";
+    tag = "v${version}";
+    hash = "sha256-5S+1YGoPMprWnlsTGGPHtlQT974TsFgct3jVPngTT1k=";
   };
 
-  propagatedBuildInputs = with python3Packages; [
-    rich
+  build-system = [
+    python3Packages.poetry-core
+  ];
+
+  dependencies = with python3Packages; [
+    appdirs
+    click
+    coloredlogs
+    more-itertools
     prompt-toolkit
-    requests
+    rich
+    requests-cache
     pygments
     pyyaml
     more-itertools
   ];
 
-  checkPhase = ''
-    $out/bin/piston --help > /dev/null
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'piston = "piston:main"' 'piston = "piston.cli:cli_app"'
   '';
 
-  nativeBuildInputs = with python3Packages; [
-    poetry-core
-  ];
-
   pythonRelaxDeps = [
     "rich"
     "more-itertools"
     "PyYAML"
+    "requests-cache"
   ];
 
-  meta = with lib; {
-    broken = stdenv.hostPlatform.isDarwin;
+  nativeCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = [ "--version" ];
+  versionCheckProgram = "${placeholder "out"}/bin/piston";
+
+  pythonImportsCheck = [ "piston" ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  meta = {
     description = "Piston api tool";
     homepage = "https://github.com/Shivansh-007/piston-cli";
-    license = licenses.mit;
-    maintainers = with maintainers; [ ethancedwards8 ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
     mainProgram = "piston";
   };
 }
