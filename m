From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] jwt-cli: migrate to pkgs/by-name
Date: Sun, 05 Jan 2025 21:08:57 +0000
Message-ID: <371254.patch.3441c3be20d3@nixpkgs.nixlore.dev>
In-Reply-To: <371254@nixpkgs.nixlore.dev>
References: <371254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371254/commits/3441c3be20d3f9c6b64f89b4ef8a94f32acbad25
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jw/jwt-cli/package.nix     | 50 ++++++++++++++++++++++++
 pkgs/tools/security/jwt-cli/default.nix | 52 -------------------------
 pkgs/top-level/all-packages.nix         |  4 --
 3 files changed, 50 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/by-name/jw/jwt-cli/package.nix
 delete mode 100644 pkgs/tools/security/jwt-cli/default.nix

diff --git a/pkgs/by-name/jw/jwt-cli/package.nix b/pkgs/by-name/jw/jwt-cli/package.nix
new file mode 100644
index 000000000000..0b73b4485d27
--- /dev/null
+++ b/pkgs/by-name/jw/jwt-cli/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gitUpdater,
+  installShellFiles,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "jwt-cli";
+  version = "6.2.0";
+
+  src = fetchFromGitHub {
+    owner = "mike-engel";
+    repo = "jwt-cli";
+    tag = version;
+    hash = "sha256-2pYCNLopvIHcKiN4qewQCdkGWHYQ6vQVCaApxGsRG9E=";
+  };
+
+  cargoHash = "sha256-M/9b+iPufq0S7P2PdPYIDS1to5WAtJbS3O/+NfO3sbY=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd jwt \
+      --bash <($out/bin/jwt completion bash) \
+      --fish <($out/bin/jwt completion fish) \
+      --zsh <($out/bin/jwt completion zsh)
+  '';
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    $out/bin/jwt --version > /dev/null
+    $out/bin/jwt decode eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIxMjM0NTY3ODkwIiwibmFtZSI6IkpvaG4gRG9lIiwiaWF0IjoxNTE2MjM5MDIyfQ.SflKxwRJSMeKKF2QT4fwpMeJf36POk6yJV_adQssw5c \
+      | grep -q 'John Doe'
+  '';
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "Super fast CLI tool to decode and encode JWTs";
+    homepage = "https://github.com/mike-engel/jwt-cli";
+    changelog = "https://github.com/mike-engel/jwt-cli/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ rycee ];
+    mainProgram = "jwt";
+  };
+}
diff --git a/pkgs/tools/security/jwt-cli/default.nix b/pkgs/tools/security/jwt-cli/default.nix
deleted file mode 100644
index 1f84fd3dd7be..000000000000
--- a/pkgs/tools/security/jwt-cli/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  gitUpdater,
-  installShellFiles,
-  rustPlatform,
-  Security,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "jwt-cli";
-  version = "6.2.0";
-
-  src = fetchFromGitHub {
-    owner = "mike-engel";
-    repo = "jwt-cli";
-    tag = version;
-    hash = "sha256-2pYCNLopvIHcKiN4qewQCdkGWHYQ6vQVCaApxGsRG9E=";
-  };
-
-  cargoHash = "sha256-M/9b+iPufq0S7P2PdPYIDS1to5WAtJbS3O/+NfO3sbY=";
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  buildInputs = lib.optional stdenv.hostPlatform.isDarwin [ Security ];
-
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd jwt \
-      --bash <($out/bin/jwt completion bash) \
-      --fish <($out/bin/jwt completion fish) \
-      --zsh <($out/bin/jwt completion zsh)
-  '';
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    $out/bin/jwt --version > /dev/null
-    $out/bin/jwt decode eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIxMjM0NTY3ODkwIiwibmFtZSI6IkpvaG4gRG9lIiwiaWF0IjoxNTE2MjM5MDIyfQ.SflKxwRJSMeKKF2QT4fwpMeJf36POk6yJV_adQssw5c \
-      | grep -q 'John Doe'
-  '';
-
-  passthru.updateScript = gitUpdater { };
-
-  meta = {
-    description = "Super fast CLI tool to decode and encode JWTs";
-    homepage = "https://github.com/mike-engel/jwt-cli";
-    changelog = "https://github.com/mike-engel/jwt-cli/releases/tag/${version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ rycee ];
-    mainProgram = "jwt";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3327d4a79f0b..5697afa3eac8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2399,10 +2399,6 @@ with pkgs;
     stdenv = if stdenv.hostPlatform.isDarwin then overrideSDK stdenv "11.0" else stdenv;
   };
 
-  jwt-cli = callPackage ../tools/security/jwt-cli {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
   kaldi = callPackage ../tools/audio/kaldi {
     inherit (darwin.apple_sdk.frameworks) Accelerate;
   };
