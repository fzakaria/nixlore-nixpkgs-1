From: "Aaron VerDow" <aaron@verdow.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] camset: init at 0-unstable-2023-05-20
Date: Sun, 09 Feb 2025 22:32:53 +0000
Message-ID: <380744.patch.7dd4c4c29ee9@nixpkgs.nixlore.dev>
In-Reply-To: <380744@nixpkgs.nixlore.dev>
References: <380744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380744/commits/7dd4c4c29ee90669354ced3b0bfb583b5c36f9c3
X-GitHub-Login: AaronVerDow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/camset/package.nix | 67 ++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/ca/camset/package.nix

diff --git a/pkgs/by-name/ca/camset/package.nix b/pkgs/by-name/ca/camset/package.nix
new file mode 100644
index 000000000000..77c6f4ee168e
--- /dev/null
+++ b/pkgs/by-name/ca/camset/package.nix
@@ -0,0 +1,67 @@
+{
+  python3Packages,
+  fetchFromGitHub,
+  copyDesktopItems,
+  makeDesktopItem,
+  gobject-introspection,
+  v4l-utils,
+  wrapGAppsHook3,
+  lib,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "camset";
+  version = "0-unstable-2023-05-20";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "azeam";
+    repo = "camset";
+    rev = "b813ba9b1d29f2d46fad268df67bf3615a324f3e";
+    hash = "sha256-vTF3MJQi9fZZDlbEj5800H22GGWOte3+KZCpSnsSTaQ=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  nativeBuildInputs = [
+    gobject-introspection
+    wrapGAppsHook3
+    copyDesktopItems
+  ];
+
+  dependencies = with python3Packages; [
+    pygobject3
+    opencv-python
+  ];
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=(
+      "''${gappsWrapperArgs[@]}"
+      --prefix PATH : ${lib.makeBinPath [ v4l-utils ]}
+    )
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "camset";
+      exec = "camset";
+      icon = "camera";
+      comment = "Adjust webcam settings";
+      desktopName = "Camset";
+      categories = [
+        "Utility"
+        "Video"
+      ];
+      type = "Application";
+    })
+  ];
+
+  meta = {
+    description = "GUI for Video4Linux adjustments of webcams";
+    homepage = "https://github.com/azeam/camset";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ averdow ];
+  };
+}
