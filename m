From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hl-log-viewer: init at 0.30.3
Date: Sun, 19 Jan 2025 20:41:37 +0000
Message-ID: <375147.patch.5af070ed4235@nixpkgs.nixlore.dev>
In-Reply-To: <375147@nixpkgs.nixlore.dev>
References: <375147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375147/commits/5af070ed42359801e392ec7acaf2cd410b8ecd73
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hl/hl-log-viewer/package.nix | 51 +++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/hl/hl-log-viewer/package.nix

diff --git a/pkgs/by-name/hl/hl-log-viewer/package.nix b/pkgs/by-name/hl/hl-log-viewer/package.nix
new file mode 100644
index 000000000000..433ad08570cc
--- /dev/null
+++ b/pkgs/by-name/hl/hl-log-viewer/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  rustPlatform,
+  installShellFiles,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "hl-log-viewer";
+  version = "0.30.3";
+
+  src = fetchFromGitHub {
+    owner = "pamburus";
+    repo = "hl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-18FzXUvpMHu3EfECgcslhReinMM6Oa1qdTKbbqFiv1w=";
+  };
+
+  cargoHash = "sha256-qx3NxWgCsCurU+TObQIvn1Xyn5IRP/iNem3s201MD4A=";
+  useFetchCargoVendor = true;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installShellCompletion --cmd hl \
+      --bash <($out/bin/hl --shell-completions bash) \
+      --fish <($out/bin/hl --shell-completions fish) \
+      --zsh <($out/bin/hl --shell-completions zsh)
+    $out/bin/hl --man-page >hl.1
+    installManPage hl.1
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/hl";
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "JSON and logfmt log converter to human readable representation";
+    homepage = "https://github.com/pamburus/hl";
+    changelog = "https://github.com/pamburus/hl/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "hl";
+    maintainers = with lib.maintainers; [ petrzjunior ];
+  };
+})
