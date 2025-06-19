From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] deepcool-digital-linux: init at 0.8.3-alpha
Date: Thu, 19 Jun 2025 19:10:43 +0000
Message-ID: <418236.patch.9f9d9144e01d@nixpkgs.nixlore.dev>
In-Reply-To: <418236@nixpkgs.nixlore.dev>
References: <418236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418236/commits/9f9d9144e01d226f8695d652ace3b44db29e6335
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../de/deepcool-digital-linux/package.nix     | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/de/deepcool-digital-linux/package.nix

diff --git a/pkgs/by-name/de/deepcool-digital-linux/package.nix b/pkgs/by-name/de/deepcool-digital-linux/package.nix
new file mode 100644
index 000000000000..427b8393a67a
--- /dev/null
+++ b/pkgs/by-name/de/deepcool-digital-linux/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  libudev-zero,
+  versionCheckHook,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "deepcool-digital-linux";
+  version = "0.8.3-alpha";
+
+  src = fetchFromGitHub {
+    owner = "Nortank12";
+    repo = "deepcool-digital-linux";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Whmjd6NCOUkE7hM3FaN7grMwcC/suL7AJDVSgnZSKzM=";
+  };
+
+  cargoHash = "sha256-K1pEbUyENPUS4QK0lztWmw8ov1fGrx8KHdODmSByfek=";
+
+  buildInputs = [ libudev-zero ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  doInstallCheck = false; # FIXME: version cmd returns 0.8.3, set to true when we switch to a stable version
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/Nortank12/deepcool-digital-linux/releases/tag/v${finalAttrs.version}";
+    description = "Linux version for the DeepCool Digital Windows software";
+    homepage = "https://github.com/Nortank12/deepcool-digital-linux";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ NotAShelf ];
+    mainProgram = "deepcool-digital-linux";
+    platforms = lib.platforms.linux;
+  };
+})
