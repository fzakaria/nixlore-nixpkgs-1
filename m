From: "Arbel Arad" <arbel@spacetime.technology>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cryptographic-id-rs: init at 0.4.1
Date: Mon, 31 Mar 2025 08:56:49 +0000
Message-ID: <394849.patch.f69cff9ccc0c@nixpkgs.nixlore.dev>
In-Reply-To: <394849@nixpkgs.nixlore.dev>
References: <394849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394849/commits/f69cff9ccc0cb2ce1687b66f0314a8fabb380d5d
X-GitHub-Login: Arbel-arad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cr/cryptographic-id-rs/package.nix        | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/cr/cryptographic-id-rs/package.nix

diff --git a/pkgs/by-name/cr/cryptographic-id-rs/package.nix b/pkgs/by-name/cr/cryptographic-id-rs/package.nix
new file mode 100644
index 000000000000..2f3268869e88
--- /dev/null
+++ b/pkgs/by-name/cr/cryptographic-id-rs/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  fetchFromGitLab,
+  rustPlatform,
+  libclang,
+  linuxHeaders,
+  pkg-config,
+  tpm2-tss,
+  protobuf,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cryptographic-id-rs";
+  version = "0.4.1";
+
+  src = fetchFromGitLab {
+    owner = "cryptographic_id";
+    repo = "cryptographic-id-rs";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-cKy3psFXV5LkUHC9UaF6QOee1kr/OXm1k2LxDCBypOA=";
+  };
+
+  cargoHash = "sha256-xlP6u+c8R6c1aevod1CwBN+8Y2M/f2jvKzWUHrgqmVM=";
+
+  nativeBuildInputs = [
+    rustPlatform.bindgenHook
+    pkg-config
+    linuxHeaders
+    protobuf
+  ];
+
+  buildInputs = [
+    tpm2-tss
+  ];
+
+  # tests are broken without access to TPM / swTPM
+  doCheck = false;
+
+  env = {
+    LIBCLANG_PATH = "${lib.getLib libclang}/lib";
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Attest the trustworthiness of a computer using asymmetric cryptography";
+    homepage = "https://gitlab.com/cryptographic_id/cryptographic-id-rs";
+    changelog = "https://gitlab.com/cryptographic_id/cryptographic-id-rs/-/releases/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ arbel-arad ];
+    mainProgram = "cryptographic-id-rs";
+  };
+})
