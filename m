From: "Joshua Peek" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] macos-defaults: init at 0.2.0
Date: Tue, 25 Feb 2025 18:27:36 +0000
Message-ID: <385079.patch.8310c41e61a0@nixpkgs.nixlore.dev>
In-Reply-To: <385079@nixpkgs.nixlore.dev>
References: <385079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385079/commits/8310c41e61a0dd8c5aab9630d0f75b0527246cfc
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/macos-defaults/package.nix | 38 ++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ma/macos-defaults/package.nix

diff --git a/pkgs/by-name/ma/macos-defaults/package.nix b/pkgs/by-name/ma/macos-defaults/package.nix
new file mode 100644
index 000000000000..00f13bfcbb21
--- /dev/null
+++ b/pkgs/by-name/ma/macos-defaults/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "macos-defaults";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "dsully";
+    repo = "macos-defaults";
+    tag = finalAttrs.version;
+    hash = "sha256-dSZjMuw7ott0dgiYo0rqekEvScmrX6iG7xHaPAgo1/E=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-xSg6WAkFPS8B1G4WqMW77egCMmOEo3rK2EKcrDYaBjA=";
+
+  checkFlags = [
+    # accesses home dir
+    "--skip=defaults::tests::plist_path_tests"
+    # accesses system_profiler
+    "--skip=defaults::tests::test_get_hardware_uuid"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool for managing macOS defaults declaratively via YAML files";
+    homepage = "https://github.com/dsully/macos-defaults";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ josh ];
+    mainProgram = "macos-defaults";
+    platforms = lib.platforms.darwin;
+  };
+})
