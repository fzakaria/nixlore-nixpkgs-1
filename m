From: "Varun Narravula" <varun@snare.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wkg: init at 0.11.0
Date: Wed, 25 Jun 2025 04:11:36 +0000
Message-ID: <419768.patch.bb8940060224@nixpkgs.nixlore.dev>
In-Reply-To: <419768@nixpkgs.nixlore.dev>
References: <419768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419768/commits/bb8940060224305125774cdbd4350172acc8df18
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c8d1798e6fded4ec8a69083f19e47462e69be8fc)
---
 pkgs/by-name/wk/wkg/package.nix | 37 +++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/wk/wkg/package.nix

diff --git a/pkgs/by-name/wk/wkg/package.nix b/pkgs/by-name/wk/wkg/package.nix
new file mode 100644
index 000000000000..c86a691dc165
--- /dev/null
+++ b/pkgs/by-name/wk/wkg/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "wkg";
+  version = "0.11.0";
+  src = fetchFromGitHub {
+    owner = "bytecodealliance";
+    repo = "wasm-pkg-tools";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-l8ArzujFirquSKMDkcoP8KukLFCRB7U8BejzMGUD59Y=";
+  };
+
+  cargoHash = "sha256-ngVnF2eLZfa4ziliAaJOmu5YbnetEovH66kWXp2w1gY=";
+
+  # A large number of tests require Internet access in order to function.
+  doCheck = false;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tools to package up WASM Components";
+    homepage = "https://github.com/bytecodealliance/wasm-pkg-tools";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ water-sucks ];
+    mainProgram = "wkg";
+  };
+})
