From: "Pim Kunis" <pim@kunis.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bpfman: init at 0.5.4
Date: Sun, 29 Dec 2024 12:13:25 +0000
Message-ID: <369098.patch.6c4e9bfc45cb@nixpkgs.nixlore.dev>
In-Reply-To: <369098@nixpkgs.nixlore.dev>
References: <369098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369098/commits/6c4e9bfc45cb17f09e3f9af37bb9b351ff6cc51d
X-GitHub-Login: pizzapim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bp/bpfman/package.nix | 71 ++++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/bp/bpfman/package.nix

diff --git a/pkgs/by-name/bp/bpfman/package.nix b/pkgs/by-name/bp/bpfman/package.nix
new file mode 100644
index 000000000000..052d0ae69945
--- /dev/null
+++ b/pkgs/by-name/bp/bpfman/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  llvmPackages_12,
+  pkg-config,
+  openssl,
+  enableSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  installShellFiles,
+  stdenv,
+  systemd,
+  ...
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "bpfman";
+  version = "0.5.4";
+
+  src = fetchFromGitHub {
+    owner = "bpfman";
+    repo = "bpfman";
+    rev = "v${version}";
+    hash = "sha256-HD8Qdy7wvV2zGoPRLYZu+NpG28T5Q4WfLr5UnZB+bkg=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-X9qSGSXRX8WEGKD4Wc2iRhmky1uGCspG8muyCsyeIiQ=";
+
+  nativeBuildInputs = [
+    llvmPackages_12.llvm
+    pkg-config
+    installShellFiles
+  ];
+  buildInputs = [ openssl ];
+
+  postInstall =
+    ''
+      compdir=./.output/completions
+      cargo xtask build-completion
+      installShellCompletion --cmd bpfman \
+        --bash $compdir/bpfman.bash \
+        --fish $compdir/bpfman.fish
+    ''
+    + lib.optionalString enableSystemd ''
+      mkdir -p $out/lib/systemd/system
+      cp scripts/bpfman.socket $out/lib/systemd/system
+      substitute scripts/bpfman.service \
+                 $out/lib/systemd/system/bpfman.service \
+                 --replace /usr/sbin/bpfman-rpc $out/bin/bpfman-rpc
+    '';
+
+  checkFlags = [
+    # Tests needing network connectivity
+    "--skip=oci_utils::image_manager::tests::image_pull_and_bytecode_verify"
+    "--skip=oci_utils::image_manager::tests::image_pull_and_bytecode_verify_legacy"
+    "--skip=oci_utils::image_manager::tests::image_pull_failure"
+    "--skip=oci_utils::image_manager::tests::image_pull_policy_never_failure"
+    "--skip=oci_utils::image_manager::tests::private_image_pull_and_bytecode_verify"
+  ];
+
+  meta = {
+    description = "An eBPF Manager for Linux and Kubernetes";
+    mainProgram = "bpfman";
+    homepage = "https://bpfman.io";
+    license = with lib.licenses; [
+      asl20
+      bsd2
+      gpl2Only
+    ];
+    maintainers = with lib.maintainers; [ pizzapim ];
+  };
+}
