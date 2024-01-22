From: "sunder" <evenquantity@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ddcci-plasmoid-backend: init at 0.1.10
Date: Mon, 22 Jan 2024 21:21:41 +0000
Message-ID: <283006.patch.8fe8a47b93e2@nixpkgs.nixlore.dev>
In-Reply-To: <283006@nixpkgs.nixlore.dev>
References: <283006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283006/commits/8fe8a47b93e2bdb60dbad5c08c775592775dcdc0
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ddcci-plasmoid-backend/default.nix        | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/ddcci-plasmoid-backend/default.nix

diff --git a/pkgs/development/python-modules/ddcci-plasmoid-backend/default.nix b/pkgs/development/python-modules/ddcci-plasmoid-backend/default.nix
new file mode 100644
index 000000000000..1a6acb73d118
--- /dev/null
+++ b/pkgs/development/python-modules/ddcci-plasmoid-backend/default.nix
@@ -0,0 +1,48 @@
+{ lib
+, fetchFromGitHub
+, python3Packages
+, ddcutil
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "ddcci-plasmoid-backend";
+  version = "0.1.10-kf6";
+
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "davidhi7";
+    repo = "ddcci-plasmoid";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-/UTIflcUyPHMQ2CQG0d2R0MaKuXYmlvnYnLNQ+nMWvw=";
+  } + "/backend";
+
+  nativeBuildInputs = with python3Packages; [
+    pythonRelaxDepsHook
+    poetry-core
+  ];
+
+  pythonRelaxDeps = [
+    "fasteners"
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    fasteners
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+  ];
+
+  preFixup = ''
+    makeWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ ddcutil ]})
+  '';
+
+  meta = with lib; {
+    description = "ddcci python backend for KDE plasma ddcci-plasmoid";
+    homepage = "https://github.com/davidhi7/ddcci-plasmoid";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ sund3RRR ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d2fceb9e64e6..21b8b994fc78 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2760,6 +2760,8 @@ self: super: with self; {
 
   dctorch = callPackage ../development/python-modules/dctorch { };
 
+  ddcci-plasmoid-backend = callPackage ../development/python-modules/ddcci-plasmoid-backend { };
+
   ddt = callPackage ../development/python-modules/ddt { };
 
   deal = callPackage ../development/python-modules/deal { };
