From: "Alex Metzger" <asm@asm.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] displayplacer: init at 1.4.0
Date: Tue, 21 Jan 2025 17:39:01 +0000
Message-ID: <375601.patch.e39bdd259885@nixpkgs.nixlore.dev>
In-Reply-To: <375601@nixpkgs.nixlore.dev>
References: <375601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375601/commits/e39bdd2598851a037dec7c1bf2ab0c20cd3face0
X-GitHub-Login: ametzger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix           |  6 ++
 pkgs/by-name/di/displayplacer/package.nix | 68 +++++++++++++++++++++++
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/di/displayplacer/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 18032c354f0c..b2fbd0def146 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1333,6 +1333,12 @@
     githubId = 90799677;
     keys = [ { fingerprint = "7931 EB4E 4712 D7BE 04F8  6D34 07EE 1FFC A58A 11C5"; } ];
   };
+  ametzger = {
+    email = "asm@asm.io";
+    name = "Alex Metzger";
+    github = "ametzger";
+    githubId = 1249020;
+  };
   amfl = {
     email = "amfl@none.none";
     github = "amfl";
diff --git a/pkgs/by-name/di/displayplacer/package.nix b/pkgs/by-name/di/displayplacer/package.nix
new file mode 100644
index 000000000000..6b3323de8fb1
--- /dev/null
+++ b/pkgs/by-name/di/displayplacer/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  versionCheckHook,
+  makeWrapper,
+  darwin,
+  apple-sdk,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "displayplacer";
+  version = "1.4.0";
+
+  src = fetchFromGitHub {
+    owner = "jakehilborn";
+    repo = "displayplacer";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-BYq8lrS8yE9ARCdAvZxiuC/2vRv6uha++WwKfM37gC0=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = [
+    apple-sdk.privateFrameworksHook
+    darwin.apple_sdk.frameworks.ApplicationServices
+    darwin.apple_sdk.frameworks.CoreDisplay
+    darwin.apple_sdk.frameworks.DisplayServices
+    darwin.apple_sdk.frameworks.Foundation
+    darwin.apple_sdk.frameworks.IOKit
+    darwin.apple_sdk.frameworks.SkyLight
+    darwin.apple_sdk.frameworks.System
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    make -C src displayplacer
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp src/displayplacer $out/bin/
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command-line utility for macOS to configure multi-display resolutions and arrangements";
+    homepage = "https://github.com/jakehilborn/displayplacer";
+    changelog = "https://github.com/jakehilborn/displayplacer/releases/tag/v${finalAttrs.version}";
+    mainProgram = "displayplacer";
+    platforms = lib.platforms.darwin;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ametzger ];
+  };
+})
