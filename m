From: "Petr Hodina" <petr.hodina@luxonis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dwfpy: init at 1.2.0
Date: Sat, 29 Mar 2025 09:12:20 +0000
Message-ID: <394237.patch.ff6633702f79@nixpkgs.nixlore.dev>
In-Reply-To: <394237@nixpkgs.nixlore.dev>
References: <394237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394237/commits/ff6633702f7958a5f38867145535c80d497a045c
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dwfpy/default.nix          | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/dwfpy/default.nix

diff --git a/pkgs/development/python-modules/dwfpy/default.nix b/pkgs/development/python-modules/dwfpy/default.nix
new file mode 100644
index 000000000000..5d076d121fbd
--- /dev/null
+++ b/pkgs/development/python-modules/dwfpy/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+  numpy,
+  typing-extensions,
+  waveforms,
+}:
+
+buildPythonPackage rec {
+  pname = "dwfpy";
+  version = "1.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mariusgreuel";
+    repo = "dwfpy";
+    rev = "v${version}";
+    hash = "sha256-Mmrp69RH02Kd6gKJDeKyzYdeIzDxGkJvzEjgewNB/H8=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    wheel
+  ];
+
+  buildInputs = [
+    waveforms
+  ];
+
+  propagatedBuildInputs = [
+    numpy
+    typing-extensions
+  ];
+
+  postPatch = ''
+    substituteInPlace src/dwfpy/bindings.py \
+      --replace "path = 'libdwf.so'" "path = '${waveforms}/lib/libdwf.so'"
+  '';
+
+  pythonImportsCheck = [ "dwfpy" ];
+
+  meta = {
+    description = "Python library for Digilent WaveForms devices";
+    homepage = "https://github.com/mariusgreuel/dwfpy";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ phodina ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 155c29d3b09a..c941d78e202a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4248,6 +4248,8 @@ self: super: with self; {
 
   dwdwfsapi = callPackage ../development/python-modules/dwdwfsapi { };
 
+  dwfpy = callPackage ../development/python-modules/dwfpy { };
+
   dyn = callPackage ../development/python-modules/dyn { };
 
   dynalite-devices = callPackage ../development/python-modules/dynalite-devices { };
