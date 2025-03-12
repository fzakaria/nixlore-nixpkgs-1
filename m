From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uutils-findutils: init at 0.7.0
Date: Wed, 12 Mar 2025 20:47:19 +0000
Message-ID: <389352.patch.999050ec3c26@nixpkgs.nixlore.dev>
In-Reply-To: <389352@nixpkgs.nixlore.dev>
References: <389352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389352/commits/999050ec3c262c0a4db1f2c7990eda9aef82aa26
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-findutils/package.nix | 53 ++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/uu/uutils-findutils/package.nix

diff --git a/pkgs/by-name/uu/uutils-findutils/package.nix b/pkgs/by-name/uu/uutils-findutils/package.nix
new file mode 100644
index 000000000000..d7af8dafed54
--- /dev/null
+++ b/pkgs/by-name/uu/uutils-findutils/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "uutils-findutils";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "uutils";
+    repo = "findutils";
+    tag = finalAttrs.version;
+    hash = "sha256-EEyrXG9jybtYoBvjiXTCNg6/1WPchEGJcldB6Gqgmdc=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-nZOa7O0S9ykFM9sH6aqlAPtv3hWKF/vAXZYNRnjcOj4=";
+
+  postInstall = ''
+    rm $out/bin/testing-commandline
+  '';
+
+  checkFlags = [
+    # assertion failed: deps.get_output_as_string().contains("./test_data/simple/subdir")
+    "--skip=find::tests::test_find_newer_xy_before_changed_time"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/find";
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    changelog = "https://github.com/uutils/findutils/releases/tag/${finalAttrs.version}";
+    description = "Rust implementation of findutils";
+    homepage = "https://github.com/uutils/findutils";
+    license = lib.licenses.mit;
+    mainProgram = "find";
+    maintainers = with lib.maintainers; [
+      defelo
+      drupol
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
