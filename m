From: "genga" <genga898@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rattler-build: init at 0.29.0
Date: Tue, 12 Nov 2024 12:00:59 +0000
Message-ID: <355402.patch.099b6c54fb3e@nixpkgs.nixlore.dev>
In-Reply-To: <355402@nixpkgs.nixlore.dev>
References: <355402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355402/commits/099b6c54fb3ec65cb27c2a6e29995e405f1cc8a7
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rattler-build: update cargoLock and add versionCheckHook

rattler-build: update buildInputs

rattler-build: update

rattler-build: update

rattler-build: add intall checks

rattler-build: replace cargoLock with useFetchCargoVendor
---
 pkgs/by-name/ra/rattler-build/package.nix | 51 +++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ra/rattler-build/package.nix

diff --git a/pkgs/by-name/ra/rattler-build/package.nix b/pkgs/by-name/ra/rattler-build/package.nix
new file mode 100644
index 000000000000..02fe37a3dcab
--- /dev/null
+++ b/pkgs/by-name/ra/rattler-build/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  versionCheckHook,
+
+  openssl,
+  pkg-config,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "rattler-build";
+  version = "0.29.0";
+
+  src = fetchFromGitHub {
+    owner = "prefix-dev";
+    repo = "rattler-build";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-MTCtDE0oX9vUIwO62sKkCGleooHU28Lq8eXzwiNPDMo=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-QONzLC1LvKkbslXZQTqxb6RHgsoUX21MXXyLVtTSvxc=";
+
+  doCheck = false; # test requires network access
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  versionCheckProgramArg = [ "-V" ];
+
+  meta = {
+    description = "Universal package builder for Windows, macOS and Linux";
+    homepage = "https://github.com/prefix-dev/rattler-build";
+    changelog = "https://github.com/prefix-dev/rattler-build/releases/tag/v${version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ genga898 ];
+    mainProgram = "rattler-build";
+  };
+}
