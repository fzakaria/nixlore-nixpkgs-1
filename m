From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] way-shell: init at 0.0.7
Date: Wed, 24 Jul 2024 15:14:34 +0000
Message-ID: <329677.patch.3717794dae63@nixpkgs.nixlore.dev>
In-Reply-To: <329677@nixpkgs.nixlore.dev>
References: <329677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329677/commits/3717794dae6375b5f0119b30b0c49de3dc9113ee
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wa/way-shell/link-against-pw.patch        | 12 +++
 pkgs/by-name/wa/way-shell/package.nix         | 77 +++++++++++++++++++
 2 files changed, 89 insertions(+)
 create mode 100644 pkgs/by-name/wa/way-shell/link-against-pw.patch
 create mode 100644 pkgs/by-name/wa/way-shell/package.nix

diff --git a/pkgs/by-name/wa/way-shell/link-against-pw.patch b/pkgs/by-name/wa/way-shell/link-against-pw.patch
new file mode 100644
index 000000000000..18153a89e31d
--- /dev/null
+++ b/pkgs/by-name/wa/way-shell/link-against-pw.patch
@@ -0,0 +1,12 @@
+diff --git a/Makefile b/Makefile
+index ace1b6a..f6f2ecf 100644
+--- a/Makefile
++++ b/Makefile
+@@ -12,6 +12,7 @@ DEPS := libadwaita-1 \
+ 		wireplumber-0.5 \
+ 		json-glib-1.0 \
+ 		libnm \
++		libpipewire-0.3 \
+ 		libpulse \
+ 		libpulse-simple \
+ 		libpulse-mainloop-glib \
diff --git a/pkgs/by-name/wa/way-shell/package.nix b/pkgs/by-name/wa/way-shell/package.nix
new file mode 100644
index 000000000000..d8a084d2ec95
--- /dev/null
+++ b/pkgs/by-name/wa/way-shell/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  wrapGAppsHook4,
+  glib,
+  gtk4,
+  gtk4-layer-shell,
+  json-glib,
+  libadwaita,
+  libpulseaudio,
+  pipewire,
+  networkmanager,
+  upower,
+  wayland-protocols,
+  wireplumber,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "way-shell";
+  version = "0.0.7";
+
+  src = fetchFromGitHub {
+    owner = "ldelossa";
+    repo = "way-shell";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-CJSoxWqHvb2AWEhOO+plcPOU2FPsl3wR96uG9Y8sHt4=";
+  };
+
+  patches = [
+    # fatal error: pipewire/keys.h: No such file or directory
+    ./link-against-pw.patch
+  ];
+
+  strictDeps = true;
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [
+    glib
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    glib
+    gtk4
+    gtk4-layer-shell
+    json-glib
+    libadwaita
+    libpulseaudio
+    networkmanager
+    pipewire
+    upower
+    wayland-protocols
+    wireplumber
+  ];
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  postInstall = ''
+    make $installFlags install-gschema
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/ldelossa/way-shell/releases/tag/v${version}";
+    description = "GNOME-like shell for wayland compositors";
+    homepage = "https://github.com/ldelossa/way-shell/";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ eclairevoyant ];
+    platforms = lib.platforms.linux;
+  };
+}
