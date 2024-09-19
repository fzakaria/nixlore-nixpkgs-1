From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] way-shell: init at 0.0.10
Date: Thu, 19 Sep 2024 15:39:42 +0000
Message-ID: <343051.patch.0959e3a970ea@nixpkgs.nixlore.dev>
In-Reply-To: <343051@nixpkgs.nixlore.dev>
References: <343051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343051/commits/0959e3a970eaf252460197e99624be5fa88a36e9
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: eclairevoyant <contactmeongithubinstead@proton.me>
---
 .../wa/way-shell/link-against-pw.patch        | 12 +++
 pkgs/by-name/wa/way-shell/package.nix         | 80 +++++++++++++++++++
 2 files changed, 92 insertions(+)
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
index 000000000000..29c73420daf2
--- /dev/null
+++ b/pkgs/by-name/wa/way-shell/package.nix
@@ -0,0 +1,80 @@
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
+  wayland-scanner,
+  wireplumber,
+  nix-update-script,
+}:
+let
+  pname = "way-shell";
+  version = "0.0.10";
+in
+stdenv.mkDerivation {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "ldelossa";
+    repo = "way-shell";
+    tag = "v${version}";
+    hash = "sha256-x+PrgAEfG84sbvsWE2366UePKQV1YZbLojo7QrW2H2s=";
+  };
+
+  patches = [
+    # fatal error: pipewire/keys.h: No such file or directory
+    ./link-against-pw.patch
+  ];
+
+  strictDeps = true;
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [
+    glib
+    pkg-config
+    wrapGAppsHook4
+    wayland-scanner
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
+    maintainers = [ lib.maintainers.NotAShelf ];
+    platforms = lib.platforms.linux;
+  };
+}
