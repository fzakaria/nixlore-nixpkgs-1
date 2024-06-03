From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] lgpio: init at 0.2.2
Date: Mon, 03 Jun 2024 15:00:40 +0000
Message-ID: <316936.patch.012ae4447b66@nixpkgs.nixlore.dev>
In-Reply-To: <316936@nixpkgs.nixlore.dev>
References: <316936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316936/commits/012ae4447b6649ed3b6aa5023bc431dc99948d34
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lg/lgpio/package.nix   | 60 +++++++++++++++++++++++++++++
 pkgs/by-name/pi/piscope/package.nix |  4 +-
 2 files changed, 61 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/lg/lgpio/package.nix

diff --git a/pkgs/by-name/lg/lgpio/package.nix b/pkgs/by-name/lg/lgpio/package.nix
new file mode 100644
index 000000000000..227203c0464b
--- /dev/null
+++ b/pkgs/by-name/lg/lgpio/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  swig,
+  # If we build the python packages, these two not null
+  buildPythonPackage ? null,
+  lgpioWithoutPython ? null,
+  # When building a python Packages, this specifies the python subproject
+  pyProject ? "",
+}:
+
+let
+  mkDerivation = if pyProject == "" then stdenv.mkDerivation else buildPythonPackage;
+  preConfigure =
+    if pyProject != "" then
+      ''
+        cd ${pyProject}
+      ''
+    else
+      '''';
+  # Emulate ldconfig when building the C API
+  postConfigure =
+    if pyProject == "" then
+      ''
+        substituteInPlace Makefile \
+          --replace ldconfig 'echo ldconfig'
+      ''
+    else
+      '''';
+  preBuild =
+    if pyProject == "PY_LGPIO" then
+      ''
+        swig -python lgpio.i
+      ''
+    else
+      '''';
+in
+mkDerivation rec {
+  pname = "lgpio";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "joan2937";
+    repo = "lg";
+    rev = "v${version}";
+    hash = "sha256-92lLV+EMuJj4Ul89KIFHkpPxVMr/VvKGEocYSW2tFiE=";
+  };
+  nativeBuildInputs = lib.optionals (pyProject == "PY_LGPIO") [ swig ];
+  buildInputs = [ lgpioWithoutPython ];
+  inherit preConfigure postConfigure preBuild;
+  makeFlags = [ "prefix=$(out)" ];
+
+  meta = with lib; {
+    description = "Linux C libraries and Python modules for manipulating GPIO";
+    homepage = "https://github.com/joan2937/lg";
+    license = with licenses; [ unlicense ];
+    maintainers = with maintainers; [ doronbehar ];
+  };
+}
diff --git a/pkgs/by-name/pi/piscope/package.nix b/pkgs/by-name/pi/piscope/package.nix
index 4caf1f9af8a6..060621669f70 100644
--- a/pkgs/by-name/pi/piscope/package.nix
+++ b/pkgs/by-name/pi/piscope/package.nix
@@ -28,9 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     wrapGAppsHook3
   ];
-  buildInputs = [
-    gtk3
-  ];
+  buildInputs = [ gtk3 ];
   # Upstream's Makefile assumes FHS
   installPhase = ''
     runHook preInstall
