From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] countryfetch: init at 0.1.9
Date: Thu, 06 Mar 2025 15:21:08 +0000
Message-ID: <387620.patch.94e7e165dac5@nixpkgs.nixlore.dev>
In-Reply-To: <387620@nixpkgs.nixlore.dev>
References: <387620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387620/commits/94e7e165dac546cbf63eaac013a1478839bc2c93
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/countryfetch/package.nix | 55 ++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/co/countryfetch/package.nix

diff --git a/pkgs/by-name/co/countryfetch/package.nix b/pkgs/by-name/co/countryfetch/package.nix
new file mode 100644
index 000000000000..f3ebd1d9e532
--- /dev/null
+++ b/pkgs/by-name/co/countryfetch/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  yq,
+  pkg-config,
+  openssl,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "countryfetch";
+  version = "0.1.9";
+
+  src = fetchFromGitHub {
+    owner = "nik-rev";
+    repo = "countryfetch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KdFgY54vXLmq6IZfJzZ1IeZ2eQuNJoCRZUV3rVuPpcY=";
+  };
+
+  postPatch = ''
+    tomlq -ti '.dependencies.openssl.features[] |= select(.!="vendored")' countryfetch/Cargo.toml
+  '';
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-XJI9k/5hdak8p0/J/x9u6lqJu/DIbX93Wwm3LALkAAw=";
+
+  env.RUSTC_BOOTSTRAP = 1;
+
+  nativeBuildInputs = [
+    pkg-config
+    yq # for `tomlq`
+  ];
+
+  buildInputs = [ openssl ];
+
+  cargoBuildFlags = [ "--package=countryfetch" ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command-line tool similar to Neofetch for obtaining information about your country";
+    homepage = "https://github.com/nik-rev/countryfetch";
+    changelog = "https://github.com/nik-rev/countryfetch/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ defelo ];
+    mainProgram = "countryfetch";
+  };
+})
