From: "Santiago Fraire Willemoes" <santiwilly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] slint-tr-extractor: init at 1.12.1
Date: Tue, 08 Jul 2025 08:52:12 +0000
Message-ID: <423433.patch.6493e3a43ffa@nixpkgs.nixlore.dev>
In-Reply-To: <423433@nixpkgs.nixlore.dev>
References: <423433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423433/commits/6493e3a43ffa530766913a790ade41473e4877ac
X-GitHub-Login: woile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/sl/slint-tr-extractor/package.nix | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/sl/slint-tr-extractor/package.nix

diff --git a/pkgs/by-name/sl/slint-tr-extractor/package.nix b/pkgs/by-name/sl/slint-tr-extractor/package.nix
new file mode 100644
index 000000000000..dc6ce2f7cd3a
--- /dev/null
+++ b/pkgs/by-name/sl/slint-tr-extractor/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+  nix-update-script,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "slint-tr-extractor";
+  version = "1.12.1";
+
+  src = fetchCrate {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-JZXysmL96jJqVngwMzSpfFKChBFutXOEvvu1tSFdwxI";
+  };
+  cargoHash = "sha256-98LCSjRVrBmS25dc4gDTNWO1mDKjlPq6XPnjFPMho3U=";
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Extract translatable strings from .slint files and generate gettext-compatible translation files";
+    mainProgram = "slint-tr-extractor";
+    homepage = "https://crates.io/crates/slint-tr-extractor";
+    changelog = "https://github.com/slint-ui/slint/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ woile ];
+  };
+})
