From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixi-pack: init at 0.3.1
Date: Mon, 30 Dec 2024 13:27:39 +0000
Message-ID: <369397.patch.aed1103e1ae4@nixpkgs.nixlore.dev>
In-Reply-To: <369397@nixpkgs.nixlore.dev>
References: <369397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369397/commits/aed1103e1ae4f3266eb44390a6769ff48f43c3b5
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixi-pack/package.nix | 52 +++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/pi/pixi-pack/package.nix

diff --git a/pkgs/by-name/pi/pixi-pack/package.nix b/pkgs/by-name/pi/pixi-pack/package.nix
new file mode 100644
index 000000000000..ce217df96ebc
--- /dev/null
+++ b/pkgs/by-name/pi/pixi-pack/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  openssl,
+  pkg-config,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "pixi-pack";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "Quantco";
+    repo = "pixi-pack";
+    tag = "v${version}";
+    hash = "sha256-gzP/01pck14cMN0PopoCO27dxncWz4yIZFAzXU+4IQ0=";
+  };
+
+  cargoHash = "sha256-2kr4mFqG8IuRR3XiiGFlEX70c4NIcdF0NICwyrdjhcs=";
+
+  buildInputs = [ openssl ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  # Needed to get openssl-sys to use pkgconfig.
+  OPENSSL_NO_VENDOR = 1;
+
+  # Tests require downloading artifacts from conda.
+  doCheck = false;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Pack and unpack conda environments created with pixi";
+    homepage = "https://github.com/Quantco/pixi-pack";
+    changelog = "https://github.com/Quantco/pixi-pack/releases/tag/v${version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      xiaoxiangmoe
+    ];
+    mainProgram = "pixi-pack";
+  };
+}
