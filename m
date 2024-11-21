From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/24] acpic: move to by-name
Date: Thu, 21 Nov 2024 07:28:23 +0000
Message-ID: <357786.patch.aebed39d0cb6@nixpkgs.nixlore.dev>
In-Reply-To: <357786@nixpkgs.nixlore.dev>
References: <357786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357786/commits/aebed39d0cb6987526361fac5b996e227d096b6c
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/acpic/default.nix | 36 ------------------------
 pkgs/by-name/ac/acpic/package.nix        | 36 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  1 -
 3 files changed, 36 insertions(+), 37 deletions(-)
 delete mode 100644 pkgs/applications/misc/acpic/default.nix
 create mode 100644 pkgs/by-name/ac/acpic/package.nix

diff --git a/pkgs/applications/misc/acpic/default.nix b/pkgs/applications/misc/acpic/default.nix
deleted file mode 100644
index eeef043f106e..000000000000
--- a/pkgs/applications/misc/acpic/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib
-, fetchPypi
-, python3Packages
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "acpic";
-  version = "1.0.0";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit version pname;
-    hash = "sha256-vQ9VxCNbOmqHIY3e1wq1wNJl5ywfU2tm62gDg3vKvcg=";
-  };
-
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "pbr>=5.8.1,<6" "pbr"
-  '';
-
-  nativeBuildInputs = with python3Packages; [
-    pbr
-    setuptools
-  ];
-
-  # no tests
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Daemon extending acpid event handling capabilities";
-    mainProgram = "acpic";
-    homepage = "https://github.com/psliwka/acpic";
-    license = licenses.wtfpl;
-    maintainers = with maintainers; [ aacebedo ];
-  };
-}
diff --git a/pkgs/by-name/ac/acpic/package.nix b/pkgs/by-name/ac/acpic/package.nix
new file mode 100644
index 000000000000..eeef043f106e
--- /dev/null
+++ b/pkgs/by-name/ac/acpic/package.nix
@@ -0,0 +1,36 @@
+{ lib
+, fetchPypi
+, python3Packages
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "acpic";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version pname;
+    hash = "sha256-vQ9VxCNbOmqHIY3e1wq1wNJl5ywfU2tm62gDg3vKvcg=";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "pbr>=5.8.1,<6" "pbr"
+  '';
+
+  nativeBuildInputs = with python3Packages; [
+    pbr
+    setuptools
+  ];
+
+  # no tests
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Daemon extending acpid event handling capabilities";
+    mainProgram = "acpic";
+    homepage = "https://github.com/psliwka/acpic";
+    license = licenses.wtfpl;
+    maintainers = with maintainers; [ aacebedo ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4587335cdb7a..6a1b226147f4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13387,7 +13387,6 @@ with pkgs;
     pdfstudioviewer
     ;
 
-  acpic = callPackage ../applications/misc/acpic/default.nix { };
 
   aeolus = callPackage ../applications/audio/aeolus { };
   aeolus-stops = callPackage ../applications/audio/aeolus/stops.nix { };
