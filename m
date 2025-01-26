From: "Braian A. Diez" <bdiez19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuicam:init at 0.0.1
Date: Sun, 26 Jan 2025 20:41:31 +0000
Message-ID: <377113.patch.ba077e0504b1@nixpkgs.nixlore.dev>
In-Reply-To: <377113@nixpkgs.nixlore.dev>
References: <377113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377113/commits/ba077e0504b1f8eea089549360bb7f8c9c226099
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuicam/package.nix | 48 ++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/tu/tuicam/package.nix

diff --git a/pkgs/by-name/tu/tuicam/package.nix b/pkgs/by-name/tu/tuicam/package.nix
new file mode 100644
index 000000000000..c75619b4d0fd
--- /dev/null
+++ b/pkgs/by-name/tu/tuicam/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  autoPatchelfHook,
+  pkg-config,
+  udev,
+  opencv,
+  llvmPackages,
+  clang,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "tuicam";
+  version = "0.0.1";
+
+  src = fetchFromGitHub {
+    owner = "hlsxx";
+    repo = "tuicam";
+    tag = "v${version}";
+    hash = "sha256-IBSkMvLAUvY6v/0DxgpaA0L/mu2s/ahHQsYJjtLNmCY=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-b+hAKnLImbadjGcxlktoL0yJ8ZEa7EUlIE6h+/fFg0k=";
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
+  doCheck = false;
+
+  meta = {
+    description = "Terminal-based camera with switchable modes";
+    homepage = "https://github.com/hlsxx/tuicam";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ linuxmobile ];
+    platforms = lib.platforms.linux;
+    mainProgram = "tuicam";
+  };
+}
