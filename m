From: "hellwolf" <hellwolf@freehell.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] slyther-analyzer: move to pkgs/by-name
Date: Mon, 26 Aug 2024 20:01:22 +0000
Message-ID: <337542.patch.dd8c898b66bb@nixpkgs.nixlore.dev>
In-Reply-To: <337542@nixpkgs.nixlore.dev>
References: <337542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337542/commits/dd8c898b66bb42c3446e551f7768a11900cc4620
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slither-analyzer/package.nix  | 100 +++++++++++++++++
 .../slither-analyzer/default.nix              | 106 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 100 insertions(+), 108 deletions(-)
 create mode 100644 pkgs/by-name/sl/slither-analyzer/package.nix
 delete mode 100644 pkgs/development/python-modules/slither-analyzer/default.nix

diff --git a/pkgs/by-name/sl/slither-analyzer/package.nix b/pkgs/by-name/sl/slither-analyzer/package.nix
new file mode 100644
index 000000000000..1af4ee5d473f
--- /dev/null
+++ b/pkgs/by-name/sl/slither-analyzer/package.nix
@@ -0,0 +1,100 @@
+{
+  slither-analyzer,
+  lib,
+  makeWrapper,
+  fetchFromGitHub,
+  python3Packages,
+  nix-update-script,
+  solc,
+  withSolc ? false,
+  testers
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "slither-analyzer";
+  version = "0.10.3";
+  pyproject = true;
+
+  disabled = python3Packages.pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "crytic";
+    repo = "slither";
+    rev = "refs/tags/${version}";
+    hash = "sha256-KWLv0tpd1FHZ9apipVPWw6VjtfYpngsH7XDQQ3luBZA=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    python3Packages.setuptools-scm
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    crytic-compile
+    web3
+    packaging
+    prettytable
+  ];
+
+  postFixup = lib.optionalString withSolc ''
+    wrapProgram $out/bin/slither \
+      --prefix PATH : "${lib.makeBinPath [ solc ]}"
+  '';
+
+  # required for pythonImportsCheck
+  postInstall = ''
+    export HOME="$TEMP"
+  '';
+
+  pythonImportsCheck = [
+    "slither"
+    "slither.all_exceptions"
+    "slither.analyses"
+    "slither.core"
+    "slither.detectors"
+    "slither.exceptions"
+    "slither.formatters"
+    "slither.printers"
+    "slither.slither"
+    "slither.slithir"
+    "slither.solc_parsing"
+    "slither.utils"
+    "slither.visitors"
+    "slither.vyper_parsing"
+  ];
+
+  # Test if the binary works during the build phase.
+  checkPhase = ''
+    runHook preCheck
+
+    HOME="$TEMP" $out/bin/slither --version
+
+    runHook postCheck
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = slither-analyzer;
+    command = "HOME=$TMPDIR slither --version";
+    version = "${version}";
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Static Analyzer for Solidity";
+    longDescription = ''
+      Slither is a Solidity static analysis framework written in Python 3. It
+      runs a suite of vulnerability detectors, prints visual information about
+      contract details, and provides an API to easily write custom analyses.
+    '';
+    homepage = "https://github.com/trailofbits/slither";
+    changelog = "https://github.com/crytic/slither/releases/tag/${version}";
+    license = licenses.agpl3Plus;
+    mainProgram = "slither";
+    maintainers = with maintainers; [
+      arturcygan
+      fab
+      hellwolf
+    ];
+  };
+}
diff --git a/pkgs/development/python-modules/slither-analyzer/default.nix b/pkgs/development/python-modules/slither-analyzer/default.nix
deleted file mode 100644
index 87cc7f7cf77c..000000000000
--- a/pkgs/development/python-modules/slither-analyzer/default.nix
+++ /dev/null
@@ -1,106 +0,0 @@
-{
-  lib,
-  nix-update-script,
-  buildPythonPackage,
-  crytic-compile,
-  fetchFromGitHub,
-  makeWrapper,
-  packaging,
-  prettytable,
-  pythonOlder,
-  setuptools-scm,
-  solc,
-  web3,
-  withSolc ? false,
-  testers,
-  slither-analyzer,
-}:
-
-buildPythonPackage rec {
-  pname = "slither-analyzer";
-  version = "0.10.3";
-  pyproject = true;
-
-  disabled = pythonOlder "3.8";
-
-  src = fetchFromGitHub {
-    owner = "crytic";
-    repo = "slither";
-    rev = "refs/tags/${version}";
-    hash = "sha256-KWLv0tpd1FHZ9apipVPWw6VjtfYpngsH7XDQQ3luBZA=";
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-    setuptools-scm
-  ];
-
-  propagatedBuildInputs = [
-    crytic-compile
-    packaging
-    prettytable
-    web3
-  ];
-
-  postFixup = lib.optionalString withSolc ''
-    wrapProgram $out/bin/slither \
-      --prefix PATH : "${lib.makeBinPath [ solc ]}"
-  '';
-
-  # required for pythonImportsCheck
-  postInstall = ''
-    export HOME="$TEMP"
-  '';
-
-  pythonImportsCheck = [
-    "slither"
-    "slither.all_exceptions"
-    "slither.analyses"
-    "slither.core"
-    "slither.detectors"
-    "slither.exceptions"
-    "slither.formatters"
-    "slither.printers"
-    "slither.slither"
-    "slither.slithir"
-    "slither.solc_parsing"
-    "slither.utils"
-    "slither.visitors"
-    "slither.vyper_parsing"
-  ];
-
-  # Test if the binary works during the build phase.
-  checkPhase = ''
-    runHook preCheck
-
-    HOME="$TEMP" $out/bin/slither --version
-
-    runHook postCheck
-  '';
-
-  passthru.tests.version = testers.testVersion {
-    package = slither-analyzer;
-    command = "HOME=$TMPDIR slither --version";
-    version = "${version}";
-  };
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = with lib; {
-    description = "Static Analyzer for Solidity";
-    longDescription = ''
-      Slither is a Solidity static analysis framework written in Python 3. It
-      runs a suite of vulnerability detectors, prints visual information about
-      contract details, and provides an API to easily write custom analyses.
-    '';
-    homepage = "https://github.com/trailofbits/slither";
-    changelog = "https://github.com/crytic/slither/releases/tag/${version}";
-    license = licenses.agpl3Plus;
-    mainProgram = "slither";
-    maintainers = with maintainers; [
-      arturcygan
-      fab
-      hellwolf
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4578b4c46e48..a374a36889d2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12350,8 +12350,6 @@ with pkgs;
 
   inherit (callPackage ../applications/networking/instant-messengers/signal-desktop {}) signal-desktop signal-desktop-beta;
 
-  slither-analyzer = with python3Packages; toPythonApplication slither-analyzer;
-
   sigma-cli = callPackage ../tools/security/sigma-cli { };
 
   signify = callPackage ../tools/security/signify { };
