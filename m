From: "Petr Hodina" <petr.hodina@luxonis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fnirsi: init at unstable-2025-07-01
Date: Sat, 12 Apr 2025 05:32:14 +0000
Message-ID: <398068.patch.cb7c35283c5a@nixpkgs.nixlore.dev>
In-Reply-To: <398068@nixpkgs.nixlore.dev>
References: <398068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398068/commits/cb7c35283c5ab330fe94cb9b8fc5da18fa147d79
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fnirsi/default.nix         | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/fnirsi/default.nix

diff --git a/pkgs/development/python-modules/fnirsi/default.nix b/pkgs/development/python-modules/fnirsi/default.nix
new file mode 100644
index 000000000000..63859235ebad
--- /dev/null
+++ b/pkgs/development/python-modules/fnirsi/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  buildPythonPackage,
+  python3Packages,
+}:
+
+buildPythonPackage rec {
+  pname = "fnirsi-usb-power-data-logger";
+  # https://github.com/baryluk/fnirsi-usb-power-data-logger/pull/26
+  version = "unstable-2025-07-01";
+
+  src = fetchFromGitHub {
+    owner = "baryluk";
+    repo = "fnirsi-usb-power-data-logger";
+    rev = "5aaecf514d92fe1ce1bfcc4051ab37c38798d264";
+    hash = "sha256-Kiq7sLh5FM6FxVDO/j7cm+nYe4ZwyNjWMHTFr78jo5Q=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    pyusb
+    crc
+  ];
+
+  format = "pyproject";
+
+  # Custom install phase if there's no setup.py
+  installPhase = ''
+    mkdir -p $out/bin
+    mkdir -p $out/${python3Packages.python.sitePackages}
+
+    # Copy Python files to site-packages
+    cp -r *.py $out/${python3Packages.python.sitePackages}/
+
+    # Create executable scripts
+    for script in fnirsi_logger.py; do
+      if [ -f $script ]; then
+        makeWrapper ${python3Packages.python.interpreter} $out/bin/''${script%.py} \
+          --add-flags "$out/${python3Packages.python.sitePackages}/$script" \
+          --set PYTHONPATH "$PYTHONPATH:$out/${python3Packages.python.sitePackages}"
+      fi
+    done
+  '';
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    mkdir -p $out/etc/udev/rules.d
+    cp udev/90-usb-power-meter.rules $out/etc/udev/rules.d
+  '';
+
+  nativeBuildInputs = [
+    python3Packages.wrapPython
+    python3Packages.setuptools
+  ];
+
+  meta = {
+    description = "USB power data logger for FNIRSI devices";
+    homepage = "https://github.com/baryluk/fnirsi-usb-power-data-logger";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ phodina ];
+    platforms = lib.platforms.all;
+    mainProgram = "fnirsi_logger";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0b82934d8f7d..1f90eb60455c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5208,6 +5208,8 @@ self: super: with self; {
 
   fritzconnection = callPackage ../development/python-modules/fritzconnection { };
 
+  fnirsi = callPackage ../development/python-modules/fnirsi { };
+
   froide = toPythonModule (pkgs.froide.override { python3Packages = self; });
 
   frozendict = callPackage ../development/python-modules/frozendict { };
