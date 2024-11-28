From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spl-token-cli: init at 5.0.0
Date: Thu, 28 Nov 2024 12:11:48 +0000
Message-ID: <359834.patch.e68804caf09f@nixpkgs.nixlore.dev>
In-Reply-To: <359834@nixpkgs.nixlore.dev>
References: <359834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359834/commits/e68804caf09ffe437881e225085e7044807a612d
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spl-token-cli/package.nix | 59 +++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/sp/spl-token-cli/package.nix

diff --git a/pkgs/by-name/sp/spl-token-cli/package.nix b/pkgs/by-name/sp/spl-token-cli/package.nix
new file mode 100644
index 000000000000..b8e9003db6b2
--- /dev/null
+++ b/pkgs/by-name/sp/spl-token-cli/package.nix
@@ -0,0 +1,59 @@
+{
+  rustPlatform,
+  lib,
+  fetchFromGitHub,
+  pkg-config,
+  systemdMinimal,
+  openssl,
+  protobuf,
+  stdenv,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "spl-token-cli";
+  version = "5.0.0";
+
+  src = fetchFromGitHub {
+    owner = "solana-labs";
+    repo = "solana-program-library";
+    rev = "refs/tags/token-cli-v${version}";
+    hash = "sha256-LV/QeQgnHI06/QJ1O6gXP6esPcJew8/LqFgQLRRGPP8=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+    protobuf
+  ];
+
+  postPatch = ''
+    substituteInPlace single-pool/cli/tests/test.rs \
+      --replace-fail "../../target/deploy/spl_single_pool.so" "../../target/${stdenv.hostPlatform.config}/release/libspl_single_pool.so"
+  '';
+
+  preCheck = ''
+    rm single-pool/js/packages/classic/tests/fixtures/spl_single_pool.so
+    cp target/${stdenv.hostPlatform.rust.rustcTarget}/release/libspl_single_pool.so single-pool/js/packages/classic/tests/fixtures/spl_single_pool.so
+  '';
+
+  buildInputs = [
+    systemdMinimal # for libudev
+    openssl
+  ];
+
+  env = {
+    OPENSSL_NO_VENDOR = true;
+  };
+
+  cargoHash = "sha256-k0fyf8qMSzQvooSspJT1EoPNzhnKDGl7zaSxTJUCZDc=";
+
+  meta = {
+    homepage = "https://spl.solana.com/token";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
+    changelog = "https://github.com/solana-labs/solana-program-library/releases/tag/token-cli-v${version}";
+    mainProgram = "";
+    license = lib.licenses.asl20;
+    description = "SPL Token program command-line utility";
+  };
+}
