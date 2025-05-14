From: =?utf-8?q?David_Chocholat=C3=BD?= <chocholaty.david@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feluda: init at 1.6.2
Date: Wed, 14 May 2025 16:19:59 +0000
Message-ID: <407066.patch.b5b7dd80c716@nixpkgs.nixlore.dev>
In-Reply-To: <407066@nixpkgs.nixlore.dev>
References: <407066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407066/commits/b5b7dd80c716ebb0a34bcef3c422c67500bb45b5
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/feluda/package.nix | 57 ++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/fe/feluda/package.nix

diff --git a/pkgs/by-name/fe/feluda/package.nix b/pkgs/by-name/fe/feluda/package.nix
new file mode 100644
index 000000000000..630df97c8c60
--- /dev/null
+++ b/pkgs/by-name/fe/feluda/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+  pkg-config,
+  openssl,
+  stdenv,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "feluda";
+  version = "1.6.2";
+
+  src = fetchFromGitHub {
+    owner = "anistark";
+    repo = "feluda";
+    tag = finalAttrs.version;
+    hash = "sha256-R8x4lN4BtVbpSHll0KVdzX7IDhArsZiJFo6qNsFrgnA=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-F5flqmoH9QykmCvuqxLhsdpm3AYhwhCG4O1oRkEOY8U=";
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    pkg-config
+  ];
+
+  # Needed to get openssl-sys to use pkg-config.
+  OPENSSL_NO_VENDOR = 1;
+  OPENSSL_LIB_DIR = "${lib.getLib openssl}/lib";
+  OPENSSL_DIR = "${lib.getDev openssl}";
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    openssl
+  ];
+
+  checkFlags = [
+    # Require internet access.
+    "--skip=licenses::tests::test_fetch_license_for_go_dependency"
+    "--skip=licenses::tests::test_fetch_license_for_python_dependency"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Detect license usage restrictions in your project";
+    homepage = "https://github.com/anistark/feluda";
+    changelog = "https://github.com/anistark/feluda/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ adda ];
+    mainProgram = "feluda";
+  };
+})
