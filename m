From: "Golbinex" <2061409-Golbinex@users.noreply.gitlab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.py-mini-racer: init at 0.6.0
Date: Sat, 16 Nov 2024 14:43:15 +0000
Message-ID: <356473.patch.6673bc0dd1d3@nixpkgs.nixlore.dev>
In-Reply-To: <356473@nixpkgs.nixlore.dev>
References: <356473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356473/commits/6673bc0dd1d334f5e135f8129d3c4f1a1c0c112d
X-GitHub-Login: Golbinex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/py-mini-racer/default.nix  | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100755 pkgs/development/python-modules/py-mini-racer/default.nix

diff --git a/pkgs/development/python-modules/py-mini-racer/default.nix b/pkgs/development/python-modules/py-mini-racer/default.nix
new file mode 100755
index 000000000000..8ec750a8d389
--- /dev/null
+++ b/pkgs/development/python-modules/py-mini-racer/default.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+}:
+
+buildPythonPackage rec {
+  pname = "py-mini-racer";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "sqreen";
+    repo = "PyMiniRacer";
+    rev = "v${version}";
+    sha256 = "sha256-r6ghH1uPbnM4cruxgcOkHv3HsC29p3fILtH3Mzpy8yQ=";
+  };
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "PyMiniRacer is a V8 bridge in Python";
+    homepage = "https://github.com/sqreen/PyMiniRacer";
+    license = licenses.isc;
+    maintainers = with maintainers; [ baksa ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bae65926011a..343cf7c9af3e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11895,6 +11895,8 @@ self: super: with self; {
 
   pymilter = callPackage ../development/python-modules/pymilter { };
 
+  py-mini-racer = callPackage ../development/python-modules/py-mini-racer { };
+
   pymilvus = callPackage ../development/python-modules/pymilvus { };
 
   pymitv = callPackage ../development/python-modules/pymitv { };
