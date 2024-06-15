From: "Sergio Ribera" <56278796+SergioRibera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simplemoji: init at 0.2.0
Date: Sat, 15 Jun 2024 22:25:51 +0000
Message-ID: <320146.patch.6ef5c4af0d4b@nixpkgs.nixlore.dev>
In-Reply-To: <320146@nixpkgs.nixlore.dev>
References: <320146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320146/commits/6ef5c4af0d4b89777528e983332884553164bd04
X-GitHub-Login: SergioRibera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simplemoji/package.nix | 60 ++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/si/simplemoji/package.nix

diff --git a/pkgs/by-name/si/simplemoji/package.nix b/pkgs/by-name/si/simplemoji/package.nix
new file mode 100644
index 000000000000..ea34ba91d6a3
--- /dev/null
+++ b/pkgs/by-name/si/simplemoji/package.nix
@@ -0,0 +1,60 @@
+{
+  autoPatchelfHook,
+  darwin,
+  fetchFromGitHub,
+  lib,
+  libxkbcommon,
+  fontconfig,
+  pkg-config,
+  rustPlatform,
+  stdenv,
+  wayland,
+  xorg,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "simplemoji";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "SergioRibera";
+    repo = "simplemoji";
+    rev = "v${version}";
+    hash = "sha256-MU31gRikMqXelWjwjMPZtfbDpybYlPTFr1u9w2843Kc=";
+  };
+
+  cargoHash = "sha256-NvNNc+V7wloPxM532uNrXoou4vnKLhFK29L2/17eB98=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    stdenv.cc.cc.libgcc
+    fontconfig.dev
+    libxkbcommon.dev
+    wayland
+    xorg.libxcb
+    xorg.libX11
+  ];
+
+  doCheck = false;
+
+  runtimeDependencies = lib.optionals stdenv.hostPlatform.isLinux [
+    wayland
+    libxkbcommon
+    xorg.libX11
+    xorg.libXcursor
+    xorg.libXrandr
+    xorg.libXi
+  ];
+
+  meta = {
+    description = "Fast Application for look your amazing emojis write in Rust";
+    homepage = "https://github.com/SergioRibera/simplemoji";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sergioribera ];
+    mainProgram = "simplemoji";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+}
