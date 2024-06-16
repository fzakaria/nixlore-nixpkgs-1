From: "Roshan Kumar" <roshaen09@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.python-ffmpeg, python312Packages.python-ffmpeg: init at 2.0.12
Date: Sun, 16 Jun 2024 03:54:32 +0000
Message-ID: <320185.patch.2dfd4f74c613@nixpkgs.nixlore.dev>
In-Reply-To: <320185@nixpkgs.nixlore.dev>
References: <320185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320185/commits/2dfd4f74c613608f34e852a3ca28d464db1ac169
X-GitHub-Login: youhaveme9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-ffmpeg/default.nix  | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-ffmpeg/default.nix

diff --git a/pkgs/development/python-modules/python-ffmpeg/default.nix b/pkgs/development/python-modules/python-ffmpeg/default.nix
new file mode 100644
index 000000000000..c3208190374b
--- /dev/null
+++ b/pkgs/development/python-modules/python-ffmpeg/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildPythonPackage,
+  pyee,
+  fetchPypi,
+  setuptools-scm,
+}:
+
+buildPythonPackage rec {
+  pname = "python_ffmpeg";
+  version = "2.0.12";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "GayAr1oGSi9TwkWvGpCbLXZI6gRVANltO81Qe4jUPcc=";
+  };
+
+  propagatedBuildInputs = [ pyee ];
+
+  nativeBuildInputs = [ setuptools-scm ];
+  pythonImportCheck = [ "ffmpeg" ];
+
+  meta = {
+    homepage = " https://github.com/jonghwanhyeon/python-ffmpeg";
+    description = "A python binding for FFmpeg which provides sync and async APIs";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ roshaen ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 483cb05e6996..790f3a35bdef 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10147,6 +10147,8 @@ self: super: with self; {
 
   python-ecobee-api = callPackage ../development/python-modules/python-ecobee-api { };
 
+  python-ffmpeg = callPackage ../development/python-modules/python-ffmpeg { };
+
   python-flirt = callPackage ../development/python-modules/python-flirt { };
 
   python-fullykiosk = callPackage ../development/python-modules/python-fullykiosk { };
