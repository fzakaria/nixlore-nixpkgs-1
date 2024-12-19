From: "Devin Droddy" <devin.droddy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ashell: init at 0.3.1
Date: Thu, 19 Dec 2024 17:57:50 +0000
Message-ID: <366601.patch.66cd5f891b85@nixpkgs.nixlore.dev>
In-Reply-To: <366601@nixpkgs.nixlore.dev>
References: <366601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366601/commits/66cd5f891b8519385f6c7feac3343e3f9beeacf0
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/ashell/package.nix | 52 ++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/as/ashell/package.nix

diff --git a/pkgs/by-name/as/ashell/package.nix b/pkgs/by-name/as/ashell/package.nix
new file mode 100644
index 000000000000..938cec3f7612
--- /dev/null
+++ b/pkgs/by-name/as/ashell/package.nix
@@ -0,0 +1,52 @@
+{
+  fetchFromGitHub,
+  lib,
+  rustPlatform,
+  autoPatchelfHook,
+  pkg-config,
+  libxkbcommon,
+  libGL,
+  pipewire,
+  libpulseaudio,
+  wayland,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "ashell";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "MalpenZibo";
+    repo = "ashell";
+    tag = version;
+    hash = "sha256-QZe67kjyHzJkZFoAOQhntYsHvvuM6L1y2wtGYTwizd4=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-iFg+xcdb0cMrrxmGr6VvbuD00eVknIlZeB7B7A1l4EI=";
+
+  nativeBuildInputs = [
+    pkg-config
+    autoPatchelfHook
+  ];
+
+  runtimeDependencies = [
+    wayland
+    libGL
+  ];
+
+  buildInputs = [
+    libpulseaudio
+    rustPlatform.bindgenHook
+    libxkbcommon
+    pipewire
+  ] ++ runtimeDependencies;
+
+  meta = {
+    description = "Ready to go Wayland status bar for Hyprland";
+    homepage = "https://github.com/MalpenZibo/ashell";
+    license = lib.licenses.mit;
+    mainProgram = "ashell";
+    maintainers = with lib.maintainers; [ justdeeevin ];
+    platforms = lib.platforms.linux;
+  };
+}
