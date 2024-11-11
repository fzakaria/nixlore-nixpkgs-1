From: "kraftnix" <kraftnix@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mdbook-variables: init at 0.2.4
Date: Mon, 11 Nov 2024 02:00:42 +0000
Message-ID: <355106.patch.99adb81b63de@nixpkgs.nixlore.dev>
In-Reply-To: <355106@nixpkgs.nixlore.dev>
References: <355106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355106/commits/99adb81b63dea3b3dabba71ec31f0ed6fd81a787
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbook-variables/package.nix | 32 ++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/md/mdbook-variables/package.nix

diff --git a/pkgs/by-name/md/mdbook-variables/package.nix b/pkgs/by-name/md/mdbook-variables/package.nix
new file mode 100644
index 000000000000..dc085dad9068
--- /dev/null
+++ b/pkgs/by-name/md/mdbook-variables/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitLab,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "mdbook-variables";
+  version = "0.2.4";
+
+  src = fetchFromGitLab {
+    owner = "tglman";
+    repo = "mdbook-variables";
+    rev = version;
+    hash = "sha256-whvRCV1g2avKegfQpMgYi+E6ETxT2tQqVS2SWRpAqF8=";
+  };
+
+  cargoHash = "sha256-uw1oWIoKi6qsObI4SkEiHwEj9QoxE9jufu9O+ZKM8DI=";
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "mdBook preprocessor to replace values with env variables";
+    mainProgram = "mdbook-variables";
+    homepage = "https://gitlab.com/tglman/mdbook-variables";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ kraftnix ];
+  };
+}
