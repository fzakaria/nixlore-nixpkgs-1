From: "Red Penguin" <redpenguin777@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] display3d: init at 0.2.1
Date: Mon, 16 Dec 2024 18:02:49 +0000
Message-ID: <365657.patch.c569f990dfab@nixpkgs.nixlore.dev>
In-Reply-To: <365657@nixpkgs.nixlore.dev>
References: <365657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365657/commits/c569f990dfabc6cec3a8979fdee4d1b8fa24b2a3
X-GitHub-Login: renpenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/display3d/package.nix | 36 +++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/di/display3d/package.nix

diff --git a/pkgs/by-name/di/display3d/package.nix b/pkgs/by-name/di/display3d/package.nix
new file mode 100644
index 000000000000..74efa2eedc3b
--- /dev/null
+++ b/pkgs/by-name/di/display3d/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "display3d";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "renpenguin";
+    repo = "display3d";
+    tag = "v${version}";
+    hash = "sha256-WGcocX3WYtTleh2f3F0yi3KBAMo1/dtlfVy1pQVhWgw=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-E4Ncg9OPlYGra794pPS9u9oyqep+k3Ser5ZxfV+uSRM=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script {};
+
+  meta = {
+    description = "CLI for rendering and animating 3D objects";
+    homepage = "https://github.com/renpenguin/display3d";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ renpenguin ];
+    mainProgram = "display3d";
+  };
+}
