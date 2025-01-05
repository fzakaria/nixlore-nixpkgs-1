From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] amber-secret: migrate to pkgs/by-name
Date: Sun, 05 Jan 2025 20:58:40 +0000
Message-ID: <371251.patch.44086f2d8ca0@nixpkgs.nixlore.dev>
In-Reply-To: <371251@nixpkgs.nixlore.dev>
References: <371251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371251/commits/44086f2d8ca028fd39958d464fa349f65c2c4e05
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amber-secret/package.nix | 33 ++++++++++++++++++++++++
 pkgs/tools/security/amber/default.nix    | 33 ------------------------
 pkgs/top-level/all-packages.nix          |  4 ---
 3 files changed, 33 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/am/amber-secret/package.nix
 delete mode 100644 pkgs/tools/security/amber/default.nix

diff --git a/pkgs/by-name/am/amber-secret/package.nix b/pkgs/by-name/am/amber-secret/package.nix
new file mode 100644
index 000000000000..d4d60e9669b9
--- /dev/null
+++ b/pkgs/by-name/am/amber-secret/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenv,
+  darwin,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  # Renaming it to amber-secret because another package named amber exists
+  pname = "amber-secret";
+  version = "0.1.7";
+
+  src = fetchFromGitHub {
+    owner = "fpco";
+    repo = "amber";
+    rev = "v${version}";
+    hash = "sha256-nduSnDhLvHpZD7Y1zeZC4nNL7P1qfLWc0yMpsdqrKHM=";
+  };
+
+  cargoHash = "sha256-DxTsbJ51TUMvc/NvsUYhRG9OxxEGrWfEPYCOYaG9PXo=";
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ darwin.apple_sdk.frameworks.Security ];
+
+  meta = {
+    description = "Manage secret values in-repo via public key cryptography";
+    homepage = "https://github.com/fpco/amber";
+    changelog = "https://github.com/fpco/amber/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ psibi ];
+    mainProgram = "amber";
+  };
+}
diff --git a/pkgs/tools/security/amber/default.nix b/pkgs/tools/security/amber/default.nix
deleted file mode 100644
index be6267925ecf..000000000000
--- a/pkgs/tools/security/amber/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  stdenv,
-  rustPlatform,
-  fetchFromGitHub,
-  Security,
-}:
-
-rustPlatform.buildRustPackage rec {
-  # Renaming it to amber-secret because another package named amber exists
-  pname = "amber-secret";
-  version = "0.1.7";
-
-  src = fetchFromGitHub {
-    owner = "fpco";
-    repo = "amber";
-    rev = "v${version}";
-    hash = "sha256-nduSnDhLvHpZD7Y1zeZC4nNL7P1qfLWc0yMpsdqrKHM=";
-  };
-
-  cargoHash = "sha256-DxTsbJ51TUMvc/NvsUYhRG9OxxEGrWfEPYCOYaG9PXo=";
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ Security ];
-
-  meta = {
-    description = "Manage secret values in-repo via public key cryptography";
-    homepage = "https://github.com/fpco/amber";
-    changelog = "https://github.com/fpco/amber/releases/tag/v${version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ psibi ];
-    mainProgram = "amber";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a73f126419bc..c3dce9b9421e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1582,10 +1582,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  amber-secret = callPackage ../tools/security/amber {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
   inherit (callPackages ../development/tools/ammonite {})
     ammonite_2_12
     ammonite_2_13
