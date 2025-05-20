From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msedit: init at 1.2.0
Date: Tue, 20 May 2025 13:50:48 +0000
Message-ID: <409075.patch.4aaab78eee71@nixpkgs.nixlore.dev>
In-Reply-To: <409075@nixpkgs.nixlore.dev>
References: <409075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409075/commits/4aaab78eee71f1b5db9c6bd630fe24452ca2faf6
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/msedit/package.nix | 67 ++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/ms/msedit/package.nix

diff --git a/pkgs/by-name/ms/msedit/package.nix b/pkgs/by-name/ms/msedit/package.nix
new file mode 100644
index 000000000000..a7af6d3bb7d8
--- /dev/null
+++ b/pkgs/by-name/ms/msedit/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+  icu,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "msedit";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "edit";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-G5U5ervW1NAQY/fnwOWv1FNuKcP+HYcAW5w87XHqgA8=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-ceAaaR+N03Dq2MHYel4sHDbbYUOr/ZrtwqJwhaUbC2o=";
+  # Requires nightly features
+  env.RUSTC_BOOTSTRAP = 1;
+
+  buildInputs = [
+    icu
+  ];
+
+  # https://github.com/microsoft/edit/blob/f8bea2be191d00baa2a4551817541ea3f8c5b03e/src/icu.rs#L834
+  # Required for Ctrl+F searching to work
+  postFixup =
+    let
+      rpathAppend = lib.makeLibraryPath [ icu ];
+    in
+    lib.optionalString stdenv.hostPlatform.isElf ''
+      patchelf $out/bin/edit \
+        --add-rpath ${rpathAppend}
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      ${stdenv.cc.targetPrefix}install_name_tool -add_rpath ${rpathAppend} $out/bin/edit
+    '';
+
+  # Disabled for now, microsoft/edit#194
+  doInstallCheck = false;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/edit";
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Simple editor for simple needs";
+    longDescription = ''
+      This editor pays homage to the classic MS-DOS Editor,
+      but with a modern interface and input controls similar to VS Code.
+      The goal is to provide an accessible editor that even users largely
+      unfamiliar with terminals can easily use.
+    '';
+    mainProgram = "edit";
+    homepage = "https://github.com/microsoft/edit";
+    changelog = "https://github.com/microsoft/edit/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ RossSmyth ];
+    platforms = lib.platforms.all;
+  };
+})
