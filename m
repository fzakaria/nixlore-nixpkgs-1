From: "Devin Droddy" <devin.droddy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bubblejail: init at 0.9.4.1
Date: Tue, 14 Jan 2025 17:41:48 +0000
Message-ID: <373790.patch.7a513f1bb3fa@nixpkgs.nixlore.dev>
In-Reply-To: <373790@nixpkgs.nixlore.dev>
References: <373790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373790/commits/7a513f1bb3fa87071addca57415098f268f55207
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bubblejail/package.nix | 63 ++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/bu/bubblejail/package.nix

diff --git a/pkgs/by-name/bu/bubblejail/package.nix b/pkgs/by-name/bu/bubblejail/package.nix
new file mode 100644
index 000000000000..2f7ce7bec7e4
--- /dev/null
+++ b/pkgs/by-name/bu/bubblejail/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  python3,
+  meson,
+  ninja,
+  stdenv,
+  fetchFromGitHub,
+  xdg-dbus-proxy,
+  bubblewrap,
+  libseccomp,
+  libnotify,
+  desktop-file-utils,
+  scdoc,
+}:
+stdenv.mkDerivation rec {
+  pname = "bubblejail";
+  version = "0.9.4.1";
+
+  src = fetchFromGitHub {
+    owner = "igo95862";
+    repo = "bubblejail";
+    tag = version;
+    hash = "sha256-zQuNS26FgQpjVmjzNjw/tHP/H2rs53jqNlYZR3kqfzU=";
+  };
+
+  patches = [
+    ../../../development/python-modules/bubblejail/scan-store.patch
+    ../../../development/python-modules/bubblejail/env-python.patch
+    ../../../development/python-modules/bubblejail/meson-options.patch
+  ];
+
+  buildInputs = with python3.pkgs; [
+    xdg-dbus-proxy
+    bubblewrap
+    libseccomp
+    libnotify
+    desktop-file-utils
+
+    # python deps
+    pyxdg
+    tomli-w
+    pyqt6
+    lxns
+    bubblejail
+  ];
+
+  nativeBuildInputs = [
+    # scdoc
+    python3.pkgs.jinja2
+    meson
+    ninja
+    python3
+  ];
+
+  meta = {
+    description = "Bubblewrap based sandboxing for desktop applications";
+    homepage = "https://github.com/igo95862/bubblejail/";
+    changelog = "https://github.com/igo95862/bubblejail/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [justdeeevin];
+    mainProgram = "bubblejail";
+  };
+}
