From: "shivaraj-bh" <me@shivaraj-bh.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omnix: init at 1.0.3
Date: Fri, 28 Feb 2025 10:24:28 +0000
Message-ID: <385761.patch.84f6e47e3101@nixpkgs.nixlore.dev>
In-Reply-To: <385761@nixpkgs.nixlore.dev>
References: <385761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385761/commits/84f6e47e31010641823373b8add9763c705823c4
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omnix/package.nix | 135 ++++++++++++++++++++++++++++++
 1 file changed, 135 insertions(+)
 create mode 100644 pkgs/by-name/om/omnix/package.nix

diff --git a/pkgs/by-name/om/omnix/package.nix b/pkgs/by-name/om/omnix/package.nix
new file mode 100644
index 000000000000..cc7fa4da2666
--- /dev/null
+++ b/pkgs/by-name/om/omnix/package.nix
@@ -0,0 +1,135 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  installShellFiles,
+  openssl,
+  cachix,
+  versionCheckHook,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "omnix";
+  version = "1.0.3";
+
+  src = fetchFromGitHub {
+    owner = "juspay";
+    repo = "omnix";
+    tag = finalAttrs.version;
+    hash = "sha256-vpjYVfs3gS+gkMSgeR3BH4hTLmi/fkWHmCKvSjFq7cg=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-Yv5X/lZdQ2vdxLzSPeLx5TNapKtCIQNc6Wy0I+4q4CI=";
+
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  # Note: The ENVs below will have to be kept in sync with <https://github.com/juspay/omnix/blob/main/nix/envs/default.nix>
+  env = {
+    OMNIX_SOURCE = finalAttrs.src;
+    CACHIX_BIN = lib.getExe cachix;
+    OM_INIT_REGISTRY = "path:${finalAttrs.src}/crates/omnix-init/registry";
+    DEVOUR_FLAKE = fetchFromGitHub {
+      owner = "srid";
+      repo = "devour-flake";
+      rev = "9fe4db872c107ea217c13b24527b68d9e4a4c01b";
+      hash = "sha256-R7MHvTh5fskzxNLBe9bher+GQBZ8ZHjz75CPQG3fSRI=";
+    };
+    NIX_SYSTEMS =
+      let
+        x86_64-linux = fetchFromGitHub {
+          owner = "nix-systems";
+          repo = "x86_64-linux";
+          rev = "2ecfcac5e15790ba6ce360ceccddb15ad16d08a8";
+          hash = "sha256-Gtqg8b/v49BFDpDetjclCYXm8mAnTrUzR0JnE2nv5aw=";
+        };
+        aarch64-linux = fetchFromGitHub {
+          owner = "nix-systems";
+          repo = "aarch64-linux";
+          rev = "aa1ce1b64c822dff925d63d3e771113f71ada1bb";
+          hash = "sha256-1Zp7TRYLXj4P5FLhQ8jBChrgAmQxR3iTypmWf9EFTnc=";
+        };
+        x86_64-darwin = fetchFromGitHub {
+          owner = "nix-systems";
+          repo = "x86_64-darwin";
+          rev = "db0463cce4cd60fb791f33a83d29a1ed53edab9b";
+          hash = "sha256-+xT9B1ZbhMg/zpJqd00S06UCZb/A2URW9bqqrZ/JTOg=";
+        };
+        aarch64-darwin = fetchFromGitHub {
+          owner = "nix-systems";
+          repo = "aarch64-darwin";
+          rev = "75e6c6912484d28ebba5769b794ffa4aff653ba2";
+          hash = "sha256-PHVNQ7y0EQYzujQRYoRdb96K0m1KSeAjSrbz2b75S6Q=";
+        };
+      in
+      builtins.toJSON {
+        inherit
+          x86_64-linux
+          aarch64-linux
+          x86_64-darwin
+          aarch64-darwin
+          ;
+      };
+    FALSE_FLAKE = fetchFromGitHub {
+      owner = "boolean-option";
+      repo = "false";
+      rev = "d06b4794a134686c70a1325df88a6e6768c6b212";
+      hash = "sha256-vLy8GQr0noEcoA+jX24FgUVBA/poV36zDWAUChN3hIY=";
+    };
+    TRUE_FLAKE = fetchFromGitHub {
+      owner = "boolean-option";
+      repo = "true";
+      rev = "6ecb49143ca31b140a5273f1575746ba93c3f698";
+      hash = "sha256-L9eyTL7njtPBUYmZRYFKCzQFDgua9U9oE7UwCzjZfl8=";
+    };
+    INSPECT_FLAKE = fetchFromGitHub {
+      owner = "juspay";
+      repo = "inspect";
+      rev = "e82e65949d2ba5283865609b8728c50ebe7573e3";
+      hash = "sha256-GTxRovvYWYn2/LDvjA73YttGuqvtKaOFZfOR9YxtST0=";
+    };
+    DEFAULT_FLAKE_SCHEMAS = "path:${finalAttrs.src}/nix/flake-schemas";
+    FLAKE_METADATA = "path:${finalAttrs.src}/crates/nix_rs/src/flake/functions/metadata";
+    FLAKE_ADDSTRINGCONTEXT = "path:${finalAttrs.src}/crates/nix_rs/src/flake/functions/addstringcontext";
+  };
+
+  # Requires networking and/or nix sandbox disabled
+  doCheck = false;
+
+  postInstall = ''
+    installShellCompletion --cmd om \
+      --bash <($out/bin/om completion bash) \
+      --fish <($out/bin/om completion fish) \
+      --zsh <($out/bin/om completion zsh)
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/om";
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Nix companion to improve developer experience";
+    homepage = "https://omnix.page";
+    changelog = "https://omnix.page/history.html#${finalAttrs.version}";
+    maintainers = with lib.maintainers; [
+      shivaraj-bh
+    ];
+    license = lib.licenses.agpl3Only;
+    mainProgram = "om";
+  };
+})
