From: "MonkieeBoi" <danny.pham26425@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] waywall: init at 0-unstable-2025-02-07
Date: Tue, 04 Mar 2025 06:11:19 +0000
Message-ID: <386915.patch.0fddd351d18f@nixpkgs.nixlore.dev>
In-Reply-To: <386915@nixpkgs.nixlore.dev>
References: <386915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386915/commits/0fddd351d18ffa132a2c7a332a156d18f0d23695
X-GitHub-Login: blue7wings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6d3b92dbaca2ee458680cc493b0a41858b6d39a7)
---
 pkgs/by-name/wa/waywall/package.nix | 71 +++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/wa/waywall/package.nix

diff --git a/pkgs/by-name/wa/waywall/package.nix b/pkgs/by-name/wa/waywall/package.nix
new file mode 100644
index 000000000000..35be45e14747
--- /dev/null
+++ b/pkgs/by-name/wa/waywall/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libGL,
+  libspng,
+  libxkbcommon,
+  luajit,
+  meson,
+  ninja,
+  pkg-config,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  xorg,
+  xwayland,
+}:
+stdenv.mkDerivation {
+  pname = "waywall";
+  version = "0-unstable-2025-02-07";
+
+  src = fetchFromGitHub {
+    owner = "tesselslate";
+    repo = "waywall";
+    rev = "be96e20997c5886af9661d9832b7902aba1e5311";
+    hash = "sha256-77GbBzHjyZuauhl0vlguUS/7jBT4qNjOLYGWBVTPjEY=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    libGL
+    libspng
+    libxkbcommon
+    luajit
+    wayland
+    wayland-protocols
+    xorg.libxcb
+    xwayland
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 waywall/waywall -t $out/bin
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Wayland compositor for Minecraft speedrunning";
+    longDescription = ''
+      Waywall is a Wayland compositor that provides various convenient
+      features (key rebinding, Ninjabrain Bot support, etc) for Minecraft
+      speedrunning. It is designed to be nested within an existing Wayland
+      session and is intended as a successor to resetti.
+    '';
+    homepage = "https://tesselslate.github.io/waywall/";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      monkieeboi
+    ];
+    platforms = lib.platforms.linux;
+    mainProgram = "waywall";
+  };
+}
