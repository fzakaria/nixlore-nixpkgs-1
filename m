From: "Yusuf" <firatyusuf.d@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] iio-hyprland: init at 0-unstable-2024-07-24
Date: Sun, 17 Mar 2024 10:25:30 +0000
Message-ID: <296607.patch.b523a839fd5c@nixpkgs.nixlore.dev>
In-Reply-To: <296607@nixpkgs.nixlore.dev>
References: <296607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296607/commits/b523a839fd5c6891c9aa38fecc58dead1ddc66bb
X-GitHub-Login: postgnostic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ii/iio-hyprland/package.nix | 42 ++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ii/iio-hyprland/package.nix

diff --git a/pkgs/by-name/ii/iio-hyprland/package.nix b/pkgs/by-name/ii/iio-hyprland/package.nix
new file mode 100644
index 000000000000..ac04d12a5778
--- /dev/null
+++ b/pkgs/by-name/ii/iio-hyprland/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  meson,
+  cmake,
+  pkg-config,
+  dbus,
+  ninja,
+}:
+
+stdenv.mkDerivation {
+  pname = "iio-hyprland";
+  version = "0-unstable-2024-07-24";
+
+  src = fetchFromGitHub {
+    owner = "JeanSchoeller";
+    repo = "iio-hyprland";
+    rev = "bbf59e10cbf293e64b765864a324e971fcc06125";
+    hash = "sha256-9tB29tP3ZQ2tU2c+FrWrGqSm70ZrJP8H9WZKzHx55zI=";
+  };
+
+  buildInputs = [ dbus ];
+  nativeBuildInputs = [
+    meson
+    cmake
+    pkg-config
+    ninja
+  ];
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Listens to iio-sensor-proxy and automatically changes Hyprland output orientation";
+    homepage = "https://github.com/JeanSchoeller/iio-hyprland/tree/master";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ yusuf-duran ];
+    platforms = lib.platforms.linux;
+    mainProgram = "iio-hyprland";
+  };
+}
