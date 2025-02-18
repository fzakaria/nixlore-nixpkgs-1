From: "Felix Plamper" <felix.plamper@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dovi-tool: init at 2.2.0
Date: Tue, 18 Feb 2025 23:24:32 +0000
Message-ID: <383196.patch.589f5b5beb68@nixpkgs.nixlore.dev>
In-Reply-To: <383196@nixpkgs.nixlore.dev>
References: <383196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383196/commits/589f5b5beb68b4c6c8c7f0f18197774af30542db
X-GitHub-Login: Plamper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dovi-tool/package.nix | 55 +++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/do/dovi-tool/package.nix

diff --git a/pkgs/by-name/do/dovi-tool/package.nix b/pkgs/by-name/do/dovi-tool/package.nix
new file mode 100644
index 000000000000..1c08f738a2e5
--- /dev/null
+++ b/pkgs/by-name/do/dovi-tool/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  fontconfig,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "dovi-tool";
+  version = "2.2.0";
+
+  src = fetchFromGitHub {
+    owner = "quietvoid";
+    repo = "dovi_tool";
+    tag = finalAttrs.version;
+    hash = "sha256-z783L6gBr9o44moKYZGwymWEMp5ZW7yOhZcpvbznXK4=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-pwB6QBLeHALbYZHzTBm/ODLPHhxM3B5n+B/0iXYNuVc=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    fontconfig
+  ];
+
+  checkFlags = [
+    # fails because nix-store is read only
+    "--skip=rpu::plot::plot_p7"
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/dovi_tool";
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI tool combining multiple utilities for working with Dolby Vision";
+    homepage = "https://github.com/quietvoid/dovi_tool";
+    changelog = "https://github.com/quietvoid/dovi_tool/releases";
+    mainProgram = "dovi_tool";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ plamper ];
+  };
+})
