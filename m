From: "Anomalocaridid" <29845794+Anomalocaridid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.color-manager: init at 0-unstable-2024-11-15
Date: Wed, 25 Dec 2024 01:27:23 +0000
Message-ID: <368041.patch.17101ad0914d@nixpkgs.nixlore.dev>
In-Reply-To: <368041@nixpkgs.nixlore.dev>
References: <368041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368041/commits/17101ad0914d594712be58d27ef264d5b0de46bf
X-GitHub-Login: Anomalocaridid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/color-manager/default.nix  | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/color-manager/default.nix

diff --git a/pkgs/development/python-modules/color-manager/default.nix b/pkgs/development/python-modules/color-manager/default.nix
new file mode 100644
index 000000000000..df9a67b8e47f
--- /dev/null
+++ b/pkgs/development/python-modules/color-manager/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  tqdm,
+  basic-colormath,
+  unstableGitUpdater,
+  setuptools,
+}:
+buildPythonPackage {
+  pname = "color-manager";
+  version = "0-unstable-2024-11-15";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "NicklasVraa";
+    repo = "Color-manager";
+    rev = "9e55e0971ecd0e3141ed5d7d9a8377f7052cef96";
+    hash = "sha256-kXRjp1sFgSiIQC9+fUQcNRK990Hd5nZwJpRGB7qRYrY=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    tqdm
+    basic-colormath
+  ];
+
+  doCheck = false;
+
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+
+  meta = {
+    description = "Recolor icon packs, themes, wallpapers and assets with a few clicks or lines of code";
+    homepage = "https://github.com/NicklasVraa/Color-manager";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ anomalocaris ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9b903352f437..31ee2ebcc6ff 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2777,6 +2777,8 @@ self: super: with self; {
 
   collidoscope = callPackage ../development/python-modules/collidoscope { };
 
+  color-manager = callPackage ../development/python-modules/color-manager { };
+
   color-operations = callPackage ../development/python-modules/color-operations { };
 
   color-parser-py = callPackage ../development/python-modules/color-parser-py { };
