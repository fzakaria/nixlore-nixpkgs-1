From: "genga" <genga898@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvidia_oc: init at 0.1.16
Date: Sat, 28 Dec 2024 17:34:33 +0000
Message-ID: <368872.patch.8b1ca5fd2b2b@nixpkgs.nixlore.dev>
In-Reply-To: <368872@nixpkgs.nixlore.dev>
References: <368872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368872/commits/8b1ca5fd2b2bd6ddfde46ea09aa3f50d0e6d462e
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nvidia_oc: update meta
---
 pkgs/by-name/nv/nvidia_oc/package.nix | 38 +++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/nv/nvidia_oc/package.nix

diff --git a/pkgs/by-name/nv/nvidia_oc/package.nix b/pkgs/by-name/nv/nvidia_oc/package.nix
new file mode 100644
index 000000000000..e5282d152240
--- /dev/null
+++ b/pkgs/by-name/nv/nvidia_oc/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "nvidia_oc";
+  version = "0.1.16";
+
+  src = fetchFromGitHub {
+    owner = "Dreaming-Codes";
+    repo = "nvidia_oc";
+    tag = version;
+    hash = "sha256-9FNulyXLHDQ/FQBAGaINRW0F3KZdRcgmDHn7vQX2L2U=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-DuuHqBhL25ghgcYxcOtWRArUqL9+c3d5mBrAcWTAFW8=";
+
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  versionCheckProgramArg = [ "--version" ];
+
+  meta = {
+    description = "Simple command line tool to overclock Nvidia GPUs using the NVML library on Linux";
+    homepage = "https://github.com/Dreaming-Codes/nvidia_oc";
+    changelog = "https://github.com/Dreaming-Codes/nvidia_oc/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ genga898 ];
+    mainProgram = "nvidia_oc";
+  };
+}
