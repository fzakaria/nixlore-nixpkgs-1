From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] garmindb: init at 3.6.3
Date: Thu, 20 Feb 2025 04:22:58 +0000
Message-ID: <383553.patch.d9628b894fe6@nixpkgs.nixlore.dev>
In-Reply-To: <383553@nixpkgs.nixlore.dev>
References: <383553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383553/commits/d9628b894fe6f7e78690be2436b78c7f6ead75b4
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ga/garmindb/package.nix | 75 ++++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/ga/garmindb/package.nix

diff --git a/pkgs/by-name/ga/garmindb/package.nix b/pkgs/by-name/ga/garmindb/package.nix
new file mode 100644
index 000000000000..b7093d52b441
--- /dev/null
+++ b/pkgs/by-name/ga/garmindb/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  writableTmpDirAsHomeHook,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "garmindb";
+  version = "3.6.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tcgoetz";
+    repo = "garmindb";
+    tag = "v${version}";
+    hash = "sha256-JAUDAYf9CH/BxwV88ziF5Zy+3ibcbieEfHrZpHSU8m0=";
+  };
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    sqlalchemy
+    python-dateutil
+    cached-property
+    tqdm
+    garth
+    fitfile
+    tcxfile
+    idbutils
+    tornado
+  ];
+
+  pythonRelaxDeps = [
+    "sqlalchemy"
+    "cached-property"
+    "tqdm"
+    "fitfile"
+    "tcxfile"
+    "idbutils"
+  ];
+
+  # require data files
+  disabledTestPaths = [
+    "test/test_activities_db.py"
+    "test/test_config.py"
+    "test/test_copy.py"
+    "test/test_db_base.py"
+    "test/test_fit_file.py"
+    "test/test_garmin_db.py"
+    "test/test_garmin_db_objects.py"
+    "test/test_garmin_summary_db.py"
+    "test/test_monitoring_db.py"
+    "test/test_profile_file.py"
+    "test/test_summary_db.py"
+    "test/test_summary_db_base.py"
+    "test/test_tcx_file.py"
+  ];
+
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  meta = {
+    description = "Download and parse data from Garmin Connect or a Garmin watch";
+    homepage = "https://github.com/tcgoetz/GarminDB";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    mainProgram = "garmindb";
+  };
+}
