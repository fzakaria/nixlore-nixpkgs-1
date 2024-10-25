From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opengothic: init at 0.80-unstable-09-10-2024
Date: Fri, 25 Oct 2024 13:58:43 +0000
Message-ID: <351178.patch.6ab0d053bf20@nixpkgs.nixlore.dev>
In-Reply-To: <351178@nixpkgs.nixlore.dev>
References: <351178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351178/commits/6ab0d053bf201e338af4698030e6164a28d09424
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opengothic/package.nix | 64 ++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/op/opengothic/package.nix

diff --git a/pkgs/by-name/op/opengothic/package.nix b/pkgs/by-name/op/opengothic/package.nix
new file mode 100644
index 000000000000..3c61f32a9526
--- /dev/null
+++ b/pkgs/by-name/op/opengothic/package.nix
@@ -0,0 +1,64 @@
+{
+  alsa-lib,
+  cmake,
+  fetchFromGitHub,
+  glslang,
+  lib,
+  libX11,
+  libXcursor,
+  libglvnd,
+  makeWrapper,
+  ninja,
+  stdenv,
+  vulkan-headers,
+  vulkan-loader,
+  vulkan-validation-layers,
+}:
+stdenv.mkDerivation {
+  pname = "opengothic";
+  version = "0.80-unstable-09-10-2024";
+
+  src = fetchFromGitHub {
+    owner = "Try";
+    repo = "OpenGothic";
+    rev = "0db60b0a956e2a2f365aa3a8bdbe366be198e641";
+    fetchSubmodules = true;
+    hash = "sha256-Hf3B7B4CaW/GsTcYs0PChpPfA9aK41pPJkImtUDgoKc=";
+  };
+
+  outputs = [
+    "dev"
+    "out"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    glslang
+    makeWrapper
+    ninja
+  ];
+
+  buildInputs = [
+    alsa-lib
+    libX11
+    libXcursor
+    libglvnd
+    vulkan-headers
+    vulkan-loader
+    vulkan-validation-layers
+  ];
+
+  postFixup = ''
+    wrapProgram $out/bin/Gothic2Notr \
+      --set LD_PRELOAD "${lib.getLib alsa-lib}/lib/libasound.so.2"
+  '';
+
+  meta = {
+    description = "Open source re-implementation of Gothic 2: Night of the Raven";
+    homepage = "https://github.com/Try/OpenGothic";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ azahi ];
+    platforms = lib.platforms.linux;
+    mainProgram = "Gothic2Notr";
+  };
+}
