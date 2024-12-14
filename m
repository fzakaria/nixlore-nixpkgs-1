From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/26] pyzstd: init at 0.16.0
Date: Sat, 14 Dec 2024 05:03:29 +0000
Message-ID: <365111.patch.ff09010af0e5@nixpkgs.nixlore.dev>
In-Reply-To: <365111@nixpkgs.nixlore.dev>
References: <365111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365111/commits/ff09010af0e58b8ded712d642b20e7268e9311db
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyzstd/default.nix         | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyzstd/default.nix

diff --git a/pkgs/development/python-modules/pyzstd/default.nix b/pkgs/development/python-modules/pyzstd/default.nix
new file mode 100644
index 000000000000..63a7ca71c2c0
--- /dev/null
+++ b/pkgs/development/python-modules/pyzstd/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+
+, setuptools
+}:
+
+buildPythonPackage rec {
+  pname = "pyzstd";
+  version = "0.16.0";
+
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    repo = "pyzstd";
+    owner = "Rogdham";
+    rev = "${version}";
+    fetchSubmodules = true;
+    hash = "sha256-//SeXs65Qcrbdyj3Ilk8XYUIgpwTej0Eaxv711g+3m8=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonImportsCheck = [ "pyzstd" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/Rogdham/pyzstd";
+    description = "Python bindings to Zstandard (zstd) compression library";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ ByteSudoer ];
+  };
+}
