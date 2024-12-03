From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] slowlorust: move to pkgs/by-name
Date: Tue, 03 Dec 2024 10:21:40 +0000
Message-ID: <361412.patch.fe5fb91889ea@nixpkgs.nixlore.dev>
In-Reply-To: <361412@nixpkgs.nixlore.dev>
References: <361412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361412/commits/fe5fb91889ea2e2dff29b2bd363af7eca4d50bbe
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slowlorust/package.nix       | 45 +++++++++++++++++++
 pkgs/tools/networking/slowlorust/default.nix | 47 --------------------
 pkgs/top-level/all-packages.nix              |  4 --
 3 files changed, 45 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/by-name/sl/slowlorust/package.nix
 delete mode 100644 pkgs/tools/networking/slowlorust/default.nix

diff --git a/pkgs/by-name/sl/slowlorust/package.nix b/pkgs/by-name/sl/slowlorust/package.nix
new file mode 100644
index 000000000000..3d3ced6d29ec
--- /dev/null
+++ b/pkgs/by-name/sl/slowlorust/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  darwin,
+  fetchFromGitHub,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "slowlorust";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "MJVL";
+    repo = "slowlorust";
+    rev = "refs/tags/${version}";
+    hash = "sha256-c4NWkQ/QvlUo1YoV2s7rWB6wQskAP5Qp1WVM23wvV3c=";
+  };
+
+  cargoHash = "sha256-Wu1mm+yJw2SddddxC5NfnMWLr+dplnRxH3AJ1/mTAKM=";
+
+  postPatch = ''
+    # https://github.com/MJVL/slowlorust/issues/2
+    substituteInPlace src/main.rs \
+      --replace-fail 'version = "1.0"' 'version = "${version}"'
+  '';
+
+  buildInputs = lib.optional stdenv.hostPlatform.isDarwin [ darwin.apple_sdk.frameworks.Security ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  versionCheckProgramArg = [ "--version" ];
+
+  meta = with lib; {
+    description = "Lightweight slowloris (HTTP DoS) tool";
+    homepage = "https://github.com/MJVL/slowlorust";
+    changelog = "https://github.com/MJVL/slowlorust/releases/tag/${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ fab ];
+    mainProgram = "slowlorust";
+  };
+}
diff --git a/pkgs/tools/networking/slowlorust/default.nix b/pkgs/tools/networking/slowlorust/default.nix
deleted file mode 100644
index efb4fb6b463c..000000000000
--- a/pkgs/tools/networking/slowlorust/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  rustPlatform,
-  Security,
-  versionCheckHook,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "slowlorust";
-  version = "0.1.1";
-
-  src = fetchFromGitHub {
-    owner = "MJVL";
-    repo = "slowlorust";
-    rev = "refs/tags/${version}";
-    hash = "sha256-c4NWkQ/QvlUo1YoV2s7rWB6wQskAP5Qp1WVM23wvV3c=";
-  };
-
-  cargoHash = "sha256-Wu1mm+yJw2SddddxC5NfnMWLr+dplnRxH3AJ1/mTAKM=";
-
-  postPatch = ''
-    # https://github.com/MJVL/slowlorust/issues/2
-    substituteInPlace src/main.rs \
-      --replace-fail 'version = "1.0"' 'version = "${version}"'
-  '';
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    Security
-  ];
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-
-  doInstallCheck = true;
-
-  versionCheckProgramArg = [ "--version" ];
-
-  meta = with lib; {
-    description = "Lightweight slowloris (HTTP DoS) tool";
-    homepage = "https://github.com/MJVL/slowlorust";
-    changelog = "https://github.com/MJVL/slowlorust/releases/tag/${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ fab ];
-    mainProgram = "slowlorust";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e6d18c1a3849..ba99cad15808 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5235,10 +5235,6 @@ with pkgs;
     ocamlPackages = ocaml-ng.ocamlPackages_4_12;
   };
 
-  slowlorust = callPackage ../tools/networking/slowlorust {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
   slstatus = callPackage ../applications/misc/slstatus {
     conf = config.slstatus.conf or null;
   };
