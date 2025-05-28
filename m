From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [bevy-cli, bevy]: init at 0-unstable-cli-v0.1.0-alpha.1
Date: Wed, 28 May 2025 14:41:55 +0000
Message-ID: <411755.patch.b969e24ae947@nixpkgs.nixlore.dev>
In-Reply-To: <411755@nixpkgs.nixlore.dev>
References: <411755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411755/commits/b969e24ae94761ee37085704dd9a98f8099460fd
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bevy-cli/package.nix | 63 ++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/be/bevy-cli/package.nix

diff --git a/pkgs/by-name/be/bevy-cli/package.nix b/pkgs/by-name/be/bevy-cli/package.nix
new file mode 100644
index 000000000000..706691638d3a
--- /dev/null
+++ b/pkgs/by-name/be/bevy-cli/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  stdenv,
+  darwin,
+  llvmPackages,
+  wasm-pack,
+  binaryen,
+}:
+let
+  version_tag = "cli-v0.1.0-alpha.1";
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "bevy_cli";
+  version = "0-unstable-${version_tag}";
+
+  src = fetchFromGitHub {
+    owner = "TheBevyFlock";
+    repo = "bevy_cli";
+    tag = version_tag;
+    hash = "sha256-v7BcmrG3/Ep+W5GkyKRD1kJ1nUxpxYlGGW3SNKh0U+8=";
+  };
+
+  cargoHash = "sha256-QrW0daIjuFQ6Khl+3sTKM0FPGz6lMiRXw0RKXGZIHC0=";
+
+  nativeBuildInputs = [
+    pkg-config
+    llvmPackages.lld
+    wasm-pack
+    binaryen
+  ];
+
+  buildInputs =
+    [
+      openssl
+    ]
+    ++ lib.optionals stdenv.isDarwin [
+      darwin.libiconv
+    ];
+
+  preBuild = ''
+    export PATH="${llvmPackages.lld}/bin:$PATH"
+  '';
+
+  # Skip tests that require WebAssembly compilation in the build environment
+  doCheck = false;
+
+  meta = {
+    description = "Bevy CLI tool and linter";
+    homepage = "https://thebevyflock.github.io/bevy_cli/";
+    downloadPage = "https://github.com/TheBevyFlock/bevy_cli";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ guelakais ];
+    platforms = lib.platforms.unix;
+    mainProgram = "bevy";
+  };
+})
