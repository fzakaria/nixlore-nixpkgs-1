From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rates: move to pkgs/by-name
Date: Tue, 03 Dec 2024 10:51:28 +0000
Message-ID: <361423.patch.5061e5448d55@nixpkgs.nixlore.dev>
In-Reply-To: <361423@nixpkgs.nixlore.dev>
References: <361423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361423/commits/5061e5448d555b415d60bb27d4f2414e577ee2cf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rates/package.nix | 42 +++++++++++++++++++++++++++++++
 pkgs/tools/misc/rates/default.nix | 42 -------------------------------
 pkgs/top-level/all-packages.nix   |  4 ---
 3 files changed, 42 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/by-name/ra/rates/package.nix
 delete mode 100644 pkgs/tools/misc/rates/default.nix

diff --git a/pkgs/by-name/ra/rates/package.nix b/pkgs/by-name/ra/rates/package.nix
new file mode 100644
index 000000000000..3360f3961666
--- /dev/null
+++ b/pkgs/by-name/ra/rates/package.nix
@@ -0,0 +1,42 @@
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
+  pname = "rates";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "lunush";
+    repo = "rates";
+    rev = "refs/tags/${version}";
+    hash = "sha256-zw2YLTrvqbGKR8Dg5W+kJTDKIfro+MNyjHXfZMXZhaw=";
+  };
+
+  cargoHash = "sha256-5EcTeMfa1GNp1q60qSgEi/I3298hXUD1Vc1K55XGW4I=";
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
+    description = "CLI tool that brings currency exchange rates right into your terminal";
+    homepage = "https://github.com/lunush/rates";
+    changelog = "https://github.com/lunush/rates/releases/tag/${version}";
+    license = with licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with maintainers; [ fab ];
+    mainProgram = "rates";
+  };
+}
diff --git a/pkgs/tools/misc/rates/default.nix b/pkgs/tools/misc/rates/default.nix
deleted file mode 100644
index 1056f184ae06..000000000000
--- a/pkgs/tools/misc/rates/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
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
-  pname = "rates";
-  version = "0.7.0";
-
-  src = fetchFromGitHub {
-    owner = "lunush";
-    repo = "rates";
-    rev = "refs/tags/${version}";
-    hash = "sha256-zw2YLTrvqbGKR8Dg5W+kJTDKIfro+MNyjHXfZMXZhaw=";
-  };
-
-  cargoHash = "sha256-5EcTeMfa1GNp1q60qSgEi/I3298hXUD1Vc1K55XGW4I=";
-
-  buildInputs = lib.optional stdenv.hostPlatform.isDarwin Security;
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-
-  doInstallCheck = true;
-
-  versionCheckProgramArg = [ "--version" ];
-
-  meta = with lib; {
-    description = "CLI tool that brings currency exchange rates right into your terminal";
-    homepage = "https://github.com/lunush/rates";
-    changelog = "https://github.com/lunush/rates/releases/tag/${version}";
-    license = with licenses; [
-      asl20
-      mit
-    ];
-    maintainers = with maintainers; [ fab ];
-    mainProgram = "rates";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e6d18c1a3849..1cfb18202e80 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18512,10 +18512,6 @@ with pkgs;
 
   qzdl = libsForQt5.callPackage ../games/qzdl { };
 
-  rates = callPackage ../tools/misc/rates {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
   rbspy = darwin.apple_sdk_11_0.callPackage ../development/tools/rbspy { };
 
   pick-colour-picker = python3Packages.callPackage ../applications/graphics/pick-colour-picker {
