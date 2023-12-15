From: "Timothy DeHerrera" <tim@nrdxp.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sway-audio-idle-inhibit: init at 0.1.1
Date: Fri, 15 Dec 2023 16:09:06 +0000
Message-ID: <274495.patch.338da5ae343e@nixpkgs.nixlore.dev>
In-Reply-To: <274495@nixpkgs.nixlore.dev>
References: <274495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274495/commits/338da5ae343e9fbdb631778642a8e24d3943d366
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/sway-audio-idle-inhibit/default.nix  | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/applications/misc/sway-audio-idle-inhibit/default.nix

diff --git a/pkgs/applications/misc/sway-audio-idle-inhibit/default.nix b/pkgs/applications/misc/sway-audio-idle-inhibit/default.nix
new file mode 100644
index 000000000000..474f9122c96d
--- /dev/null
+++ b/pkgs/applications/misc/sway-audio-idle-inhibit/default.nix
@@ -0,0 +1,48 @@
+{ fetchFromGitHub
+, lib
+, libpulseaudio
+, meson
+, ninja
+, pkg-config
+, stdenv
+, wayland
+, wayland-protocols
+, ...
+}:
+let
+  pname = "sway-audio-idle-inhibit";
+  version = "0.1.1";
+  owner = "ErikReider";
+  repo = "SwayAudioIdleInhibit";
+in
+stdenv.mkDerivation {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    inherit owner repo;
+    rev = "v${version}";
+    hash = "sha256-XUUUUeaXO7GApwe5vA/zxBrR1iCKvkQ/PMGelNXapbA=";
+  };
+
+  buildInputs = [
+    libpulseaudio
+    wayland
+    wayland-protocols
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  meta = with lib; {
+    description = "Prevents swayidle from sleeping while any application is outputting or receiving audio";
+    homepage = "https://github.com/${owner}/${repo}";
+    changelog = "https://github.com/${owner}/${repo}/releases/tag/v${version}";
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ nrdxp ];
+    mainProgram = pname;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a82f9472f186..513b3becbf82 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32660,6 +32660,7 @@ with pkgs;
   swaywsr = callPackage ../applications/window-managers/sway/wsr.nix { };
   sway-assign-cgroups = callPackage ../applications/window-managers/sway/assign-cgroups.nix { };
   sway-contrib = recurseIntoAttrs (callPackages ../applications/window-managers/sway/contrib.nix { });
+  sway-audio-idle-inhibit = callPackage ../applications/misc/sway-audio-idle-inhibit { };
 
   swaycons = callPackage ../applications/window-managers/sway/swaycons.nix { };
 
