From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hydra-check: init at 2.0.1
Date: Wed, 27 Nov 2024 07:34:30 +0000
Message-ID: <359514.patch.b01235edfa2d@nixpkgs.nixlore.dev>
In-Reply-To: <359514@nixpkgs.nixlore.dev>
References: <359514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359514/commits/b01235edfa2d082339d22d14fa23eb841173021b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hydra-check/package.nix | 52 +++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/hy/hydra-check/package.nix

diff --git a/pkgs/by-name/hy/hydra-check/package.nix b/pkgs/by-name/hy/hydra-check/package.nix
new file mode 100644
index 000000000000..11bd4c99373f
--- /dev/null
+++ b/pkgs/by-name/hy/hydra-check/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  stdenv,
+  installShellFiles,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "hydra-check";
+  version = "2.0.1";
+
+  src = fetchFromGitHub {
+    owner = "nix-community";
+    repo = "hydra-check";
+    rev = "v${version}";
+    hash = "sha256-QdCXToHNymOdlTyQjk9eo7LTznGKB+3pIOgjjaGoTXg=";
+  };
+
+  cargoHash = "sha256-iqFUMok36G1qSUbfY7WD6etY0dtfro3F7mLoOELzxbs=";
+
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd hydra-check \
+      --bash <($out/bin/hydra-check --shell-completion bash) \
+      --fish <($out/bin/hydra-check --shell-completion fish) \
+      --zsh <($out/bin/hydra-check --shell-completion zsh)
+  '';
+
+  meta = {
+    description = "Check hydra for the build status of a package";
+    homepage = "https://github.com/nix-community/hydra-check";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      makefu
+      artturin
+      bryango
+      doronbehar
+    ];
+    mainProgram = "hydra-check";
+  };
+}
