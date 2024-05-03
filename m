From: "aviac" <aviac@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chore: migrate to by-name package
Date: Fri, 03 May 2024 05:47:20 +0000
Message-ID: <308721.patch.735fffa17bd6@nixpkgs.nixlore.dev>
In-Reply-To: <308721@nixpkgs.nixlore.dev>
References: <308721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308721/commits/735fffa17bd6d2adaecd248911378cae3f19b8b0
X-GitHub-Login: JasmineLowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../codeberg-cli/default.nix                  | 53 ------------------
 pkgs/by-name/co/codeberg-cli/package.nix      | 55 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 55 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/applications/version-management/codeberg-cli/default.nix
 create mode 100644 pkgs/by-name/co/codeberg-cli/package.nix

diff --git a/pkgs/applications/version-management/codeberg-cli/default.nix b/pkgs/applications/version-management/codeberg-cli/default.nix
deleted file mode 100644
index 8ece876ca595..000000000000
--- a/pkgs/applications/version-management/codeberg-cli/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  CoreServices,
-  Security,
-  fetchFromGitea,
-  installShellFiles,
-  openssl,
-  pkg-config,
-  rustPlatform,
-  stdenv,
-}:
-rustPlatform.buildRustPackage (
-  finalAttrs: {
-    pname = "codeberg-cli";
-    version = "0.4.0";
-
-    src = fetchFromGitea {
-      domain = "codeberg.org";
-      owner = "RobWalt";
-      repo = "codeberg-cli";
-      rev = "v${finalAttrs.version}";
-      hash = "sha256-g5V3Noqh7Y9v/t/dt7n45/NblqNtpZCKELPc9DOkb8A=";
-    };
-
-    cargoHash = "sha256-zTg/3PcFWzBmKZA7lRIpM3P03d1qpNVBczqWFbnxpic=";
-    nativeBuildInputs = [
-      pkg-config
-      installShellFiles
-    ];
-
-    buildInputs =
-      [ openssl ]
-      ++ lib.optionals stdenv.isDarwin [
-        CoreServices
-        Security
-      ];
-
-    postInstall = ''
-      installShellCompletion --cmd berg \
-        --bash <($out/bin/berg completion bash) \
-        --fish <($out/bin/berg completion fish) \
-        --zsh <($out/bin/berg completion zsh)
-    '';
-
-    meta = with lib; {
-      description = "CLI Tool for Codeberg similar to gh and glab";
-      homepage = "https://codeberg.org/RobWalt/codeberg-cli";
-      license = with licenses; [ agpl3Plus ];
-      maintainers = with maintainers; [ robwalt ];
-      mainProgram = "berg";
-    };
-  }
-)
diff --git a/pkgs/by-name/co/codeberg-cli/package.nix b/pkgs/by-name/co/codeberg-cli/package.nix
new file mode 100644
index 000000000000..074d7bc2c8eb
--- /dev/null
+++ b/pkgs/by-name/co/codeberg-cli/package.nix
@@ -0,0 +1,55 @@
+{
+  darwin,
+  fetchFromGitea,
+  installShellFiles,
+  lib,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  stdenv,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "codeberg-cli";
+  version = "0.4.0";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "RobWalt";
+    repo = "codeberg-cli";
+    rev = "v${version}";
+    hash = "sha256-g5V3Noqh7Y9v/t/dt7n45/NblqNtpZCKELPc9DOkb8A=";
+  };
+
+  cargoHash = "sha256-zTg/3PcFWzBmKZA7lRIpM3P03d1qpNVBczqWFbnxpic=";
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
+
+  buildInputs =
+    [ openssl ]
+    ++ lib.optionals stdenv.isDarwin (
+      let
+        d = darwin.apple_sdk.frameworks;
+      in
+      [
+        d.CoreServices
+        d.Security
+      ]
+    );
+
+  postInstall = ''
+    installShellCompletion --cmd berg \
+      --bash <($out/bin/berg completion bash) \
+      --fish <($out/bin/berg completion fish) \
+      --zsh <($out/bin/berg completion zsh)
+  '';
+
+  meta = with lib; {
+    description = "CLI Tool for Codeberg similar to gh and glab";
+    homepage = "https://codeberg.org/RobWalt/codeberg-cli";
+    license = with licenses; [ agpl3Plus ];
+    maintainers = with maintainers; [ robwalt ];
+    mainProgram = "berg";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8824b55e1991..972684d2a856 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -504,10 +504,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  codeberg-cli = callPackage ../applications/version-management/codeberg-cli {
-    inherit (darwin.apple_sdk.frameworks) Security CoreServices;
-  };
-
   conftest = callPackage ../development/tools/conftest { };
 
   coldsnap = callPackage ../tools/admin/coldsnap {
