From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/24] meerk40t: move to by-name
Date: Thu, 21 Nov 2024 07:28:30 +0000
Message-ID: <357786.patch.63cbba7c1476@nixpkgs.nixlore.dev>
In-Reply-To: <357786@nixpkgs.nixlore.dev>
References: <357786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357786/commits/63cbba7c14760095ba79d352f2a4662c9bf92290
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/meerk40t/camera.nix  | 39 ----------
 pkgs/applications/misc/meerk40t/default.nix | 82 ---------------------
 pkgs/by-name/me/meerk40t/camera.nix         | 39 ++++++++++
 pkgs/by-name/me/meerk40t/package.nix        | 82 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  1 -
 5 files changed, 121 insertions(+), 122 deletions(-)
 delete mode 100644 pkgs/applications/misc/meerk40t/camera.nix
 delete mode 100644 pkgs/applications/misc/meerk40t/default.nix
 create mode 100644 pkgs/by-name/me/meerk40t/camera.nix
 create mode 100644 pkgs/by-name/me/meerk40t/package.nix

diff --git a/pkgs/applications/misc/meerk40t/camera.nix b/pkgs/applications/misc/meerk40t/camera.nix
deleted file mode 100644
index ab2a70ad8eb2..000000000000
--- a/pkgs/applications/misc/meerk40t/camera.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib
-, python3
-, fetchPypi
-}:
-
-let
-  inherit (python3.pkgs) buildPythonPackage;
-in
-buildPythonPackage rec {
-  pname = "meerk40t-camera";
-  version = "0.1.9";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-uGCBHdgWoorVX2XqMCg0YBweb00sQ9ZSbJe8rlGeovs=";
-  };
-
-  postPatch = ''
-    sed -i '/meerk40t/d' setup.py
-  '';
-
-  propagatedBuildInputs = with python3.pkgs; [
-    opencv4
-  ];
-
-  pythonImportsCheck = [
-    "camera"
-  ];
-
-  doCheck = false;
-
-  meta = with lib; {
-    description = "MeerK40t camera plugin";
-    license = licenses.mit;
-    homepage = "https://github.com/meerk40t/meerk40t-camera";
-    maintainers = with maintainers; [ hexa ];
-  };
-}
diff --git a/pkgs/applications/misc/meerk40t/default.nix b/pkgs/applications/misc/meerk40t/default.nix
deleted file mode 100644
index 18b4b0b9d2b2..000000000000
--- a/pkgs/applications/misc/meerk40t/default.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{ lib
-, fetchFromGitHub
-, meerk40t-camera
-, python3Packages
-, gtk3
-, wrapGAppsHook3
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "MeerK40t";
-  version = "0.9.4000";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "meerk40t";
-    repo = pname;
-    rev = "refs/tags/${version}";
-    hash = "sha256-ceDnnHdmJ6VOrM9pSxjeKQ748E8fsIqSQ36qFpXc9Ac=";
-  };
-
-  nativeBuildInputs = [
-    wrapGAppsHook3
-  ] ++ (with python3Packages; [
-    setuptools
-  ]);
-
-  # prevent double wrapping
-  dontWrapGApps = true;
-
-  # https://github.com/meerk40t/meerk40t/blob/main/setup.py
-  propagatedBuildInputs = with python3Packages; [
-    meerk40t-camera
-    numpy
-    pyserial
-    pyusb
-    setuptools
-    wxpython
-  ]
-  ++ lib.flatten (lib.attrValues optional-dependencies);
-
-  optional-dependencies = with python3Packages; {
-    cam = [
-      opencv4
-    ];
-    camhead = [
-      opencv4
-    ];
-    dxf = [
-      ezdxf
-    ];
-    gui = [
-      wxpython
-      pillow
-      opencv4
-      ezdxf
-    ];
-  };
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}"
-    )
-    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  '';
-
-  nativeCheckInputs = with python3Packages; [
-    unittestCheckHook
-  ];
-
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
-  meta = with lib; {
-    changelog = "https://github.com/meerk40t/meerk40t/releases/tag/${version}";
-    description = "MeerK40t LaserCutter Software";
-    mainProgram = "meerk40t";
-    homepage = "https://github.com/meerk40t/meerk40t";
-    license = licenses.mit;
-    maintainers = with maintainers; [ hexa ];
-  };
-}
diff --git a/pkgs/by-name/me/meerk40t/camera.nix b/pkgs/by-name/me/meerk40t/camera.nix
new file mode 100644
index 000000000000..ab2a70ad8eb2
--- /dev/null
+++ b/pkgs/by-name/me/meerk40t/camera.nix
@@ -0,0 +1,39 @@
+{ lib
+, python3
+, fetchPypi
+}:
+
+let
+  inherit (python3.pkgs) buildPythonPackage;
+in
+buildPythonPackage rec {
+  pname = "meerk40t-camera";
+  version = "0.1.9";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-uGCBHdgWoorVX2XqMCg0YBweb00sQ9ZSbJe8rlGeovs=";
+  };
+
+  postPatch = ''
+    sed -i '/meerk40t/d' setup.py
+  '';
+
+  propagatedBuildInputs = with python3.pkgs; [
+    opencv4
+  ];
+
+  pythonImportsCheck = [
+    "camera"
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "MeerK40t camera plugin";
+    license = licenses.mit;
+    homepage = "https://github.com/meerk40t/meerk40t-camera";
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/by-name/me/meerk40t/package.nix b/pkgs/by-name/me/meerk40t/package.nix
new file mode 100644
index 000000000000..18b4b0b9d2b2
--- /dev/null
+++ b/pkgs/by-name/me/meerk40t/package.nix
@@ -0,0 +1,82 @@
+{ lib
+, fetchFromGitHub
+, meerk40t-camera
+, python3Packages
+, gtk3
+, wrapGAppsHook3
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "MeerK40t";
+  version = "0.9.4000";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "meerk40t";
+    repo = pname;
+    rev = "refs/tags/${version}";
+    hash = "sha256-ceDnnHdmJ6VOrM9pSxjeKQ748E8fsIqSQ36qFpXc9Ac=";
+  };
+
+  nativeBuildInputs = [
+    wrapGAppsHook3
+  ] ++ (with python3Packages; [
+    setuptools
+  ]);
+
+  # prevent double wrapping
+  dontWrapGApps = true;
+
+  # https://github.com/meerk40t/meerk40t/blob/main/setup.py
+  propagatedBuildInputs = with python3Packages; [
+    meerk40t-camera
+    numpy
+    pyserial
+    pyusb
+    setuptools
+    wxpython
+  ]
+  ++ lib.flatten (lib.attrValues optional-dependencies);
+
+  optional-dependencies = with python3Packages; {
+    cam = [
+      opencv4
+    ];
+    camhead = [
+      opencv4
+    ];
+    dxf = [
+      ezdxf
+    ];
+    gui = [
+      wxpython
+      pillow
+      opencv4
+      ezdxf
+    ];
+  };
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}"
+    )
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  nativeCheckInputs = with python3Packages; [
+    unittestCheckHook
+  ];
+
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
+  meta = with lib; {
+    changelog = "https://github.com/meerk40t/meerk40t/releases/tag/${version}";
+    description = "MeerK40t LaserCutter Software";
+    mainProgram = "meerk40t";
+    homepage = "https://github.com/meerk40t/meerk40t";
+    license = licenses.mit;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c1b3288ebd4c..845eb470b14a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14399,7 +14399,6 @@ with pkgs;
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
 
-  meerk40t = callPackage ../applications/misc/meerk40t { };
 
   meerk40t-camera = callPackage ../applications/misc/meerk40t/camera.nix { };
 
