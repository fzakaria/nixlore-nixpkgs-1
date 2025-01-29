From: "Braian A. Diez" <bdiez19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuicam:init at 0.0.2
Date: Wed, 29 Jan 2025 21:40:08 +0000
Message-ID: <377825.patch.e0482ff4a3cf@nixpkgs.nixlore.dev>
In-Reply-To: <377825@nixpkgs.nixlore.dev>
References: <377825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377825/commits/e0482ff4a3cff94655fb8145378d506420e1ce78
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuicam/package.nix | 52 ++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/tu/tuicam/package.nix

diff --git a/pkgs/by-name/tu/tuicam/package.nix b/pkgs/by-name/tu/tuicam/package.nix
new file mode 100644
index 000000000000..6fd231e74e9e
--- /dev/null
+++ b/pkgs/by-name/tu/tuicam/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  autoPatchelfHook,
+  pkg-config,
+  udev,
+  opencv,
+  clang,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "tuicam";
+  version = "0.0.2";
+
+  src = fetchFromGitHub {
+    owner = "hlsxx";
+    repo = "tuicam";
+    tag = "v${version}";
+    hash = "sha256-4Ae9SIhKNIdHReQbAwZbxErBA66Y7IxKj5M4kEFrplA=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-Mvf5isXN8DQhL8fpYUn0seAFlqVeBF8apaL7RQqtjmU=";
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    pkg-config
+    clang
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    udev
+    opencv
+  ];
+
+  # Test require Camera Hardware
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal-based camera with switchable modes";
+    homepage = "https://github.com/hlsxx/tuicam";
+    changelog = "https://github.com/hlsxx/tuicam/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ linuxmobile ];
+    platforms = lib.platforms.linux;
+    mainProgram = "tuicam";
+  };
+}
