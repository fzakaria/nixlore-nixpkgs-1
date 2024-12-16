From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-ext-ctl: init at 1.1.0
Date: Mon, 16 Dec 2024 02:50:17 +0000
Message-ID: <365486.patch.8736508e49af@nixpkgs.nixlore.dev>
In-Reply-To: <365486@nixpkgs.nixlore.dev>
References: <365486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365486/commits/8736508e49afd1b5b6f4dc6f5ada72cf750f2c7e
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-ext-ctl/package.nix | 41 ++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/co/cosmic-ext-ctl/package.nix

diff --git a/pkgs/by-name/co/cosmic-ext-ctl/package.nix b/pkgs/by-name/co/cosmic-ext-ctl/package.nix
new file mode 100644
index 000000000000..9812b7f88eff
--- /dev/null
+++ b/pkgs/by-name/co/cosmic-ext-ctl/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+  cosmic-comp,
+}:
+let
+  version = "1.1.0";
+in
+rustPlatform.buildRustPackage {
+  pname = "cosmic-ext-ctl";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "cosmic-utils";
+    repo = "cosmic-ctl";
+    tag = "v${version}";
+    hash = "sha256-dcUzrJcwJpzbYPuqdHgm43NYbaowsFmFP4sS0cfzNAg=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-EReo2hkBaIO1YOBx4D9rQSXlx+3NK5VQtj59jfZZI/0=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/cosmic-ctl";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI for COSMIC Desktop configuration management";
+    changelog = "https://github.com/cosmic-utils/cosmic-ctl/releases/tag/v${version}";
+    homepage = "https://github.com/cosmic-utils/cosmic-ctl";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ HeitorAugustoLN ];
+    mainProgram = "cosmic-ctl";
+    inherit (cosmic-comp.meta) platforms;
+  };
+}
