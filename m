From: "nartsisss" <nartsiss+git@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gping: move to pkgs/by-name
Date: Thu, 09 Jan 2025 00:53:50 +0000
Message-ID: <372259.patch.41cf2b03a58a@nixpkgs.nixlore.dev>
In-Reply-To: <372259@nixpkgs.nixlore.dev>
References: <372259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372259/commits/41cf2b03a58aa938d47e14c1d87d11bb2fc3558e
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gping/package.nix       | 56 +++++++++++++++++++++++++
 pkgs/tools/networking/gping/default.nix | 56 -------------------------
 pkgs/top-level/all-packages.nix         |  2 -
 3 files changed, 56 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/by-name/gp/gping/package.nix
 delete mode 100644 pkgs/tools/networking/gping/default.nix

diff --git a/pkgs/by-name/gp/gping/package.nix b/pkgs/by-name/gp/gping/package.nix
new file mode 100644
index 000000000000..62c36d0b1db7
--- /dev/null
+++ b/pkgs/by-name/gp/gping/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  iputils,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "gping";
+  version = "1.19.0";
+
+  src = fetchFromGitHub {
+    owner = "orf";
+    repo = "gping";
+    tag = "gping-v${version}";
+    hash = "sha256-RTjYgsi3PmmPufdTcxZr+Laipa32Kkq1M1eHSAJVWZQ=";
+  };
+
+  cargoHash = "sha256-c1GCF7Nztv7EpnPGPMRKdAQmeauy6OfI97e0nZWXe7E=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isLinux [ iputils ];
+
+  postInstall = ''
+    installManPage gping.1
+  '';
+
+  # Requires internet access
+  checkFlags = [
+    "--skip=test::tests::test_integration_any"
+    "--skip=test::tests::test_integration_ip6"
+    "--skip=test::tests::test_integration_ipv4"
+  ];
+
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  versionCheckProgramArg = [ "--version" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Ping, but with a graph";
+    homepage = "https://github.com/orf/gping";
+    changelog = "https://github.com/orf/gping/releases/tag/gping-v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ cafkafk ];
+    mainProgram = "gping";
+  };
+}
diff --git a/pkgs/tools/networking/gping/default.nix b/pkgs/tools/networking/gping/default.nix
deleted file mode 100644
index 62c36d0b1db7..000000000000
--- a/pkgs/tools/networking/gping/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  rustPlatform,
-  fetchFromGitHub,
-  installShellFiles,
-  iputils,
-  versionCheckHook,
-  nix-update-script,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "gping";
-  version = "1.19.0";
-
-  src = fetchFromGitHub {
-    owner = "orf";
-    repo = "gping";
-    tag = "gping-v${version}";
-    hash = "sha256-RTjYgsi3PmmPufdTcxZr+Laipa32Kkq1M1eHSAJVWZQ=";
-  };
-
-  cargoHash = "sha256-c1GCF7Nztv7EpnPGPMRKdAQmeauy6OfI97e0nZWXe7E=";
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isLinux [ iputils ];
-
-  postInstall = ''
-    installManPage gping.1
-  '';
-
-  # Requires internet access
-  checkFlags = [
-    "--skip=test::tests::test_integration_any"
-    "--skip=test::tests::test_integration_ip6"
-    "--skip=test::tests::test_integration_ipv4"
-  ];
-
-  doInstallCheck = true;
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-
-  versionCheckProgramArg = [ "--version" ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Ping, but with a graph";
-    homepage = "https://github.com/orf/gping";
-    changelog = "https://github.com/orf/gping/releases/tag/gping-v${version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ cafkafk ];
-    mainProgram = "gping";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index feff714b2c7f..aafa7c850c29 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2328,8 +2328,6 @@ with pkgs;
     inherit (darwin) libobjc libresolv;
   };
 
-  gping = callPackage ../tools/networking/gping { };
-
   greg = callPackage ../applications/audio/greg {
     pythonPackages = python3Packages;
   };
