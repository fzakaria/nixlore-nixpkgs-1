From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] coinlive: move to pkgs/by-name
Date: Tue, 03 Dec 2024 09:41:29 +0000
Message-ID: <361398.patch.36f08301c23d@nixpkgs.nixlore.dev>
In-Reply-To: <361398@nixpkgs.nixlore.dev>
References: <361398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361398/commits/36f08301c23da885cb4c9e009d837527e09c78ae
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coinlive/package.nix | 52 ++++++++++++++++++++++++++++
 pkgs/tools/misc/coinlive/default.nix | 52 ----------------------------
 pkgs/top-level/all-packages.nix      |  4 ---
 3 files changed, 52 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/by-name/co/coinlive/package.nix
 delete mode 100644 pkgs/tools/misc/coinlive/default.nix

diff --git a/pkgs/by-name/co/coinlive/package.nix b/pkgs/by-name/co/coinlive/package.nix
new file mode 100644
index 000000000000..96c5fe8e4ef1
--- /dev/null
+++ b/pkgs/by-name/co/coinlive/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  darwin,
+  fetchFromGitHub,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "coinlive";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "mayeranalytics";
+    repo = "coinlive";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-llw97jjfPsDd4nYi6lb9ug6sApPoD54WlzpJswvdbRs=";
+  };
+
+  cargoHash = "sha256-T1TgwnohUDvfpn6GXNP4xJGHM3aenMK+ORxE3z3PPA4=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs =
+    [
+      openssl
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      darwin.apple_sdk.frameworks.Security
+    ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  checkFlags = [
+    # Test requires network access
+    "--skip=utils::test_get_infos"
+  ];
+
+  doInstallCheck = true;
+
+  meta = with lib; {
+    description = "Live cryptocurrency prices CLI";
+    homepage = "https://github.com/mayeranalytics/coinlive";
+    changelog = "https://github.com/mayeranalytics/coinlive/releases/tag/v${version}";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ fab ];
+    mainProgram = "coinlive";
+  };
+}
diff --git a/pkgs/tools/misc/coinlive/default.nix b/pkgs/tools/misc/coinlive/default.nix
deleted file mode 100644
index a24ff65d45ca..000000000000
--- a/pkgs/tools/misc/coinlive/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  openssl,
-  pkg-config,
-  rustPlatform,
-  Security,
-  versionCheckHook,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "coinlive";
-  version = "0.2.2";
-
-  src = fetchFromGitHub {
-    owner = "mayeranalytics";
-    repo = "coinlive";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-llw97jjfPsDd4nYi6lb9ug6sApPoD54WlzpJswvdbRs=";
-  };
-
-  cargoHash = "sha256-T1TgwnohUDvfpn6GXNP4xJGHM3aenMK+ORxE3z3PPA4=";
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs =
-    [
-      openssl
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      Security
-    ];
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-
-  checkFlags = [
-    # Test requires network access
-    "--skip=utils::test_get_infos"
-  ];
-
-  doInstallCheck = true;
-
-  meta = with lib; {
-    description = "Live cryptocurrency prices CLI";
-    homepage = "https://github.com/mayeranalytics/coinlive";
-    changelog = "https://github.com/mayeranalytics/coinlive/releases/tag/v${version}";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ fab ];
-    mainProgram = "coinlive";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e6d18c1a3849..c23552649fa5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8946,10 +8946,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) OpenGL;
   };
 
-  coinlive = callPackage ../tools/misc/coinlive {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
   inherit (cosmopolitan) cosmocc;
 
   ctranslate2 = callPackage ../development/libraries/ctranslate2 rec {
