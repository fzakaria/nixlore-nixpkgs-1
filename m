From: "Tim Schumacher" <timschumi@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyalsaaudio: init at 0.11.0
Date: Sat, 26 Oct 2024 22:17:30 +0000
Message-ID: <351536.patch.c713db2b9fe7@nixpkgs.nixlore.dev>
In-Reply-To: <351536@nixpkgs.nixlore.dev>
References: <351536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351536/commits/c713db2b9fe7ec1d0e7641a6ef7471012279ec96
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyalsaaudio/default.nix    | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyalsaaudio/default.nix

diff --git a/pkgs/development/python-modules/pyalsaaudio/default.nix b/pkgs/development/python-modules/pyalsaaudio/default.nix
new file mode 100644
index 000000000000..7697f6bdf78f
--- /dev/null
+++ b/pkgs/development/python-modules/pyalsaaudio/default.nix
@@ -0,0 +1,34 @@
+{
+  alsa-lib,
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+}:
+
+buildPythonPackage rec {
+  pname = "pyalsaaudio";
+  version = "0.11.0";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-p4qdyjNSSyyQZLNOIfWrh0JyMTzzJKmndZLzlqXg/dw=";
+  };
+
+  buildInputs = [
+    alsa-lib
+  ];
+
+  pythonImportsCheck = [ "alsaaudio" ];
+
+  # Unit tests exist in test.py, but they require hardware (and therefore /dev) access.
+  doCheck = false;
+
+  meta = with lib; {
+    description = "ALSA wrappers for Python";
+    homepage = "https://github.com/larsimmisch/pyalsaaudio";
+    changelog = "https://github.com/larsimmisch/pyalsaaudio/blob/${version}/CHANGES.md";
+    license = licenses.psfl;
+    maintainers = with maintainers; [ timschumi ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e4926959ab1..a65271d86570 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10197,6 +10197,8 @@ self: super: with self; {
 
   pyaehw4a1 = callPackage ../development/python-modules/pyaehw4a1 { };
 
+  pyalsaaudio = callPackage ../development/python-modules/pyalsaaudio { };
+
   pyatag = callPackage ../development/python-modules/pyatag { };
 
   pyatem = callPackage ../development/python-modules/pyatem { };
