From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pdfarranger: migrate to pkgs/by-name
Date: Thu, 04 Jul 2024 16:38:01 +0000
Message-ID: <324611.patch.55cdd65163c3@nixpkgs.nixlore.dev>
In-Reply-To: <324611@nixpkgs.nixlore.dev>
References: <324611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324611/commits/55cdd65163c34fa899557305ffc68fad02ed7d39
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/pdfarranger/default.nix | 60 -------------------
 pkgs/by-name/pd/pdfarranger/package.nix       | 60 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 60 insertions(+), 62 deletions(-)
 delete mode 100644 pkgs/applications/misc/pdfarranger/default.nix
 create mode 100644 pkgs/by-name/pd/pdfarranger/package.nix

diff --git a/pkgs/applications/misc/pdfarranger/default.nix b/pkgs/applications/misc/pdfarranger/default.nix
deleted file mode 100644
index 5dda053eb753..000000000000
--- a/pkgs/applications/misc/pdfarranger/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{ fetchFromGitHub
-, lib
-, wrapGAppsHook3
-, python3Packages
-, gtk3
-, poppler_gi
-, libhandy
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "pdfarranger";
-  version = "1.11.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "pdfarranger";
-    repo = "pdfarranger";
-    rev = "refs/tags/${version}";
-    hash = "sha256-bHV6EluA7xp+HyejnSWJwfRBDcTuZq5Gzz0KWIs0qhA=";
-  };
-
-  nativeBuildInputs = [
-    wrapGAppsHook3
-  ] ++ (with python3Packages; [
-    setuptools
-  ]);
-
-  buildInputs = [
-    gtk3
-    poppler_gi
-    libhandy
-  ];
-
-  propagatedBuildInputs = with python3Packages; [
-    pygobject3
-    pikepdf
-    img2pdf
-    setuptools
-    python-dateutil
-  ];
-
-  # incompatible with wrapGAppsHook3
-  strictDeps = false;
-  dontWrapGApps = true;
-  preFixup = ''
-    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  '';
-
-  doCheck = false; # no tests
-
-  meta = with lib; {
-    inherit (src.meta) homepage;
-    description = "Merge or split pdf documents and rotate, crop and rearrange their pages using an interactive and intuitive graphical interface";
-    mainProgram = "pdfarranger";
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ symphorien ];
-    license = licenses.gpl3Plus;
-    changelog = "https://github.com/pdfarranger/pdfarranger/releases/tag/${version}";
-  };
-}
diff --git a/pkgs/by-name/pd/pdfarranger/package.nix b/pkgs/by-name/pd/pdfarranger/package.nix
new file mode 100644
index 000000000000..5dda053eb753
--- /dev/null
+++ b/pkgs/by-name/pd/pdfarranger/package.nix
@@ -0,0 +1,60 @@
+{ fetchFromGitHub
+, lib
+, wrapGAppsHook3
+, python3Packages
+, gtk3
+, poppler_gi
+, libhandy
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "pdfarranger";
+  version = "1.11.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pdfarranger";
+    repo = "pdfarranger";
+    rev = "refs/tags/${version}";
+    hash = "sha256-bHV6EluA7xp+HyejnSWJwfRBDcTuZq5Gzz0KWIs0qhA=";
+  };
+
+  nativeBuildInputs = [
+    wrapGAppsHook3
+  ] ++ (with python3Packages; [
+    setuptools
+  ]);
+
+  buildInputs = [
+    gtk3
+    poppler_gi
+    libhandy
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    pygobject3
+    pikepdf
+    img2pdf
+    setuptools
+    python-dateutil
+  ];
+
+  # incompatible with wrapGAppsHook3
+  strictDeps = false;
+  dontWrapGApps = true;
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  doCheck = false; # no tests
+
+  meta = with lib; {
+    inherit (src.meta) homepage;
+    description = "Merge or split pdf documents and rotate, crop and rearrange their pages using an interactive and intuitive graphical interface";
+    mainProgram = "pdfarranger";
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ symphorien ];
+    license = licenses.gpl3Plus;
+    changelog = "https://github.com/pdfarranger/pdfarranger/releases/tag/${version}";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 56cd947e5bec..6a20e0cb6e81 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11601,8 +11601,6 @@ with pkgs;
 
   pdf-quench = callPackage ../applications/misc/pdf-quench { };
 
-  pdfarranger = callPackage ../applications/misc/pdfarranger { };
-
   briss = callPackage ../tools/graphics/briss { };
 
   brickd = callPackage ../servers/brickd { };
