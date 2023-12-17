From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soco-cli: 0.4.55 -> 0.4.73
Date: Sun, 17 Dec 2023 10:56:18 +0000
Message-ID: <274959.patch.819924bbf8ee@nixpkgs.nixlore.dev>
In-Reply-To: <274959@nixpkgs.nixlore.dev>
References: <274959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274959/commits/819924bbf8ee07f1e709d1d6486ff365f774dcfc
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soco-cli/package.nix  | 42 +++++++++++++++++++++++++++
 pkgs/tools/audio/soco-cli/default.nix | 42 ---------------------------
 pkgs/top-level/all-packages.nix       |  2 --
 3 files changed, 42 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/by-name/so/soco-cli/package.nix
 delete mode 100644 pkgs/tools/audio/soco-cli/default.nix

diff --git a/pkgs/by-name/so/soco-cli/package.nix b/pkgs/by-name/so/soco-cli/package.nix
new file mode 100644
index 000000000000..b2b415414c79
--- /dev/null
+++ b/pkgs/by-name/so/soco-cli/package.nix
@@ -0,0 +1,42 @@
+{ lib
+, fetchFromGitHub
+, python3
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "soco-cli";
+  version = "0.4.73";
+  format = "setuptools";
+
+  disabled = python3.pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "avantrec";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-WxBwHjh5tCXclQXqrHrpvZdcQU93RObteAfZyyVvKf0=";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [
+    fastapi
+    rangehttpserver
+    soco
+    tabulate
+    uvicorn
+  ];
+
+  # Tests wants to communicate with hardware
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "soco_cli"
+  ];
+
+  meta = {
+    description = "Command-line interface to control Sonos sound systems";
+    homepage = "https://github.com/avantrec/soco-cli";
+    license = with lib.licenses; [ asl20 ];
+    mainProgram = "sonos";
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/tools/audio/soco-cli/default.nix b/pkgs/tools/audio/soco-cli/default.nix
deleted file mode 100644
index 068f916e4ef0..000000000000
--- a/pkgs/tools/audio/soco-cli/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ lib
-, fetchFromGitHub
-, python3
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "soco-cli";
-  version = "0.4.55";
-  format = "setuptools";
-
-  disabled = python3.pythonOlder "3.6";
-
-  src = fetchFromGitHub rec {
-    owner = "avantrec";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-zdu1eVtVBTYa47KjGc5fqKN6olxp98RoLGT2sNCfG9E=";
-  };
-
-  propagatedBuildInputs = with python3.pkgs; [
-    fastapi
-    rangehttpserver
-    soco
-    tabulate
-    uvicorn
-  ];
-
-  # Tests wants to communicate with hardware
-  doCheck = false;
-
-  pythonImportsCheck = [
-    "soco_cli"
-  ];
-
-  meta = with lib; {
-    description = "Command-line interface to control Sonos sound systems";
-    homepage = "https://github.com/avantrec/soco-cli";
-    license = with licenses; [ asl20 ];
-    maintainers = with maintainers; [ fab ];
-    mainProgram = "sonos";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e4736778d84b..4d89535ffc89 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25117,8 +25117,6 @@ with pkgs;
 
   socket_wrapper = callPackage ../development/libraries/socket_wrapper { };
 
-  soco-cli = callPackage ../tools/audio/soco-cli { };
-
   sofia_sip = callPackage ../development/libraries/sofia-sip {
     inherit (darwin.apple_sdk.frameworks) SystemConfiguration;
   };
