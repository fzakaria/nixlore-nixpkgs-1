From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bauh: init at 0.10.7
Date: Wed, 03 Apr 2024 19:25:06 +0000
Message-ID: <301331.patch.dbfc3602f503@nixpkgs.nixlore.dev>
In-Reply-To: <301331@nixpkgs.nixlore.dev>
References: <301331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301331/commits/dbfc3602f5035e648f90088171372466e08b6294
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bauh/package.nix | 39 ++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ba/bauh/package.nix

diff --git a/pkgs/by-name/ba/bauh/package.nix b/pkgs/by-name/ba/bauh/package.nix
new file mode 100644
index 000000000000..d26283a3e90f
--- /dev/null
+++ b/pkgs/by-name/ba/bauh/package.nix
@@ -0,0 +1,39 @@
+{ lib
+, fetchPypi
+, python3Packages
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "bauh";
+  version = "0.10.7";
+  pyproject = true;
+
+  src= fetchPypi{
+    inherit pname version;
+    hash = "sha256-N6zvEbx0Y2GGB9f5emmhNcWN6z0oPK0qoazKq0gIRC0=";
+  };
+
+  build-system = with python3Packages; [
+    build
+    installer
+    setuptools
+    wheel
+  ];
+
+  dependencies = with python3Packages; [
+    colorama
+    dateutil
+    pyaml
+    pyqt5
+    requests
+  ];
+
+  meta = with lib; {
+    description = "GUI for managing your Linux applications. Supports AppImage, Debian, Arch, Flatpak, Snap and Web apps";
+    homepage = "https://github.com/vinifmor/bauh";
+    license = licenses.zlib;
+    maintainers = with maintainers; [ ByteSudoer ];
+    mainProgram = "bauh";
+    platforms = platforms.unix;
+  };
+}
