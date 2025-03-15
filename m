From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proksi: init at 0.5.3
Date: Sat, 15 Mar 2025 04:27:17 +0000
Message-ID: <390012.patch.2cfb2f281f9e@nixpkgs.nixlore.dev>
In-Reply-To: <390012@nixpkgs.nixlore.dev>
References: <390012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390012/commits/2cfb2f281f9e6d11516eb8e1a719f9b3f56ee676
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proksi/package.nix | 83 ++++++++++++++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/pr/proksi/package.nix

diff --git a/pkgs/by-name/pr/proksi/package.nix b/pkgs/by-name/pr/proksi/package.nix
new file mode 100644
index 000000000000..f60a31829f2e
--- /dev/null
+++ b/pkgs/by-name/pr/proksi/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  yq,
+  pkg-config,
+  cmake,
+  openssl,
+  zstd,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "proksi";
+  version = "0.5.3";
+
+  src = fetchFromGitHub {
+    owner = "luizfonseca";
+    repo = "proksi";
+    tag = "proksi-v${finalAttrs.version}";
+    hash = "sha256-zwLF6yL/EqyBtZ+hHXLJRe2UaZyhSzotEFYlpoLXKZ4=";
+  };
+
+  postPatch = ''
+    tomlq -ti 'del(.bench)' crates/proksi/Cargo.toml
+  '';
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-vFZUcHh/gI4fdlM6LcN+6kjweLUnPNYNq6Y+XxWoSl8=";
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake # required for libz-ng-sys
+    yq # for `tomlq`
+  ];
+
+  buildInputs = [
+    openssl
+    zstd
+  ];
+
+  cargoBuildFlags = [ "--package=proksi" ];
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+
+  checkFlags = [
+    # requires network access
+    "--skip=services::discovery::test::test_domain_addr"
+
+    # these tests don't fail themselves, however they invoke clap which tries to parse configuration
+    # from the command line, which would normally be empty, but here it includes the `--skip` flags
+    # above which clap doesn't recognize and thus rejects
+    "--skip=config::tests::"
+  ];
+
+  env = {
+    OPENSSL_NO_VENDOR = true;
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+  };
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "proksi-v(.*)"
+    ];
+  };
+
+  meta = {
+    description = "Batteries-included CDN, reverse proxy and Load Balancer using Cloudflare Pingora";
+    homepage = "https://github.com/luizfonseca/proksi";
+    changelog = "https://github.com/luizfonseca/proksi/blob/proksi-v${finalAttrs.version}/CHANGELOG.md";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ defelo ];
+    mainProgram = "proksi";
+  };
+})
