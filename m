From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nelm: init at 1.3.0
Date: Thu, 08 May 2025 22:10:29 +0000
Message-ID: <405390.patch.7db1e8551eb0@nixpkgs.nixlore.dev>
In-Reply-To: <405390@nixpkgs.nixlore.dev>
References: <405390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405390/commits/7db1e8551eb0bbc41103ec0b1646e1679c5ff88a
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nelm/package.nix | 68 ++++++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/ne/nelm/package.nix

diff --git a/pkgs/by-name/ne/nelm/package.nix b/pkgs/by-name/ne/nelm/package.nix
new file mode 100644
index 000000000000..b0aa0d15648a
--- /dev/null
+++ b/pkgs/by-name/ne/nelm/package.nix
@@ -0,0 +1,68 @@
+{
+  buildGoModule,
+  buildPackages,
+  fetchFromGitHub,
+  installShellFiles,
+  lib,
+  stdenv,
+  versionCheckHook,
+}:
+buildGoModule (finalAttrs: {
+  pname = "nelm";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "werf";
+    repo = "nelm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-voSGwr4wpei9U5L/6uAcapjNZ5CVn49mwngfsXMcxB0=";
+  };
+
+  vendorHash = "sha256-kLFQtRAsxA7fdQIgpa0eV3hSpX5pAGT1DTGeGkawvVk=";
+
+  subPackages = [ "cmd/nelm" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/werf/nelm/internal/common.Brand=Nelm"
+    "-X github.com/werf/nelm/internal/common.Version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  preCheck = ''
+    # Test all packages.
+    unset subPackages
+  '';
+
+  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
+    let
+      emulator = stdenv.hostPlatform.emulator buildPackages;
+    in
+    ''
+      for shell in bash fish zsh; do
+        installShellCompletion \
+          --cmd nelm \
+          --$shell <(${emulator} $out/bin/nelm completion $shell)
+      done
+    ''
+  );
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "version";
+
+  meta = {
+    description = "Kubernetes deployment tool, alternative to Helm 3";
+    longDescription = ''
+      Nelm is a Helm 3 alternative. It is a Kubernetes deployment tool that
+      manages Helm Charts and deploys them to Kubernetes.
+    '';
+    homepage = "https://github.com/werf/nelm";
+    changelog = "https://github.com/werf/nelm/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.azahi ];
+    mainProgram = "nelm";
+  };
+})
