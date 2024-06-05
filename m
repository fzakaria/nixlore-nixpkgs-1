From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] green-recorder: init at 3.2.10
Date: Wed, 05 Jun 2024 09:40:21 +0000
Message-ID: <317399.patch.40e1ba66fc8f@nixpkgs.nixlore.dev>
In-Reply-To: <317399@nixpkgs.nixlore.dev>
References: <317399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317399/commits/40e1ba66fc8fd2c9d7c83b06ac064e6a23307e71
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/green-recorder/package.nix | 51 ++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/gr/green-recorder/package.nix

diff --git a/pkgs/by-name/gr/green-recorder/package.nix b/pkgs/by-name/gr/green-recorder/package.nix
new file mode 100644
index 000000000000..278bd638d33e
--- /dev/null
+++ b/pkgs/by-name/gr/green-recorder/package.nix
@@ -0,0 +1,51 @@
+{ lib
+, python3
+, fetchFromGitHub
+, gettext
+, glade
+, gobject-introspection
+, libappindicator
+, wrapGAppsHook
+, xorg
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "green-recorder";
+  version = "3.2.10";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dvershinin";
+    repo = "green-recorder";
+    rev = version;
+    hash = "sha256-w2jQo2nsem4AOW2PTRDdhGwdT8Ji62FoP7BiH8v+gLA=";
+  };
+
+  nativeBuildInputs = [
+    gettext
+    gobject-introspection
+    python3.pkgs.setuptools
+    python3.pkgs.wheel
+    wrapGAppsHook
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    appdirs
+    glade
+    libappindicator
+    pydbus
+    pygobject3
+    setuptools
+    xorg.xdpyinfo
+  ];
+
+  meta = with lib; {
+    description = "A simple screen recorder for Linux desktop. Supports GNOME Wayland & Xorg";
+    homepage = "https://github.com/dvershinin/green-recorder";
+    changelog = "https://github.com/dvershinin/green-recorder/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ fgaz ];
+    mainProgram = "green-recorder";
+    platforms = platforms.linux;
+  };
+}
