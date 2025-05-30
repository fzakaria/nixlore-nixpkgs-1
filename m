From: "Allison Bentley" <allison@bentley.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] python3Packages.rosettasciio: init at 0.9.0
Date: Fri, 30 May 2025 21:30:08 +0000
Message-ID: <412482.patch.910681ed0cea@nixpkgs.nixlore.dev>
In-Reply-To: <412482@nixpkgs.nixlore.dev>
References: <412482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412482/commits/910681ed0cea350c7c059ab34a065d06af29c2b9
X-GitHub-Login: hcenge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rosettasciio/default.nix   | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/rosettasciio/default.nix

diff --git a/pkgs/development/python-modules/rosettasciio/default.nix b/pkgs/development/python-modules/rosettasciio/default.nix
new file mode 100644
index 000000000000..8bcd2f627e03
--- /dev/null
+++ b/pkgs/development/python-modules/rosettasciio/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+
+  dask,
+  python-dateutil,
+  numpy,
+  pint,
+  python-box,
+  pyyaml,
+}:
+
+buildPythonPackage rec {
+  pname = "rosettasciio";
+  version = "0.9.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-USkXV4eeOv42yBLpWPLOl48sQZeUtGnU3KCcz9jhibk=";
+  };
+
+  disabled = pythonOlder "3.9";
+
+  dependencies = [
+    dask
+    python-dateutil
+    numpy
+    pint
+    python-box
+    pyyaml
+  ];
+
+  pythonImportsCheck = [ "rsciio" ];
+
+  meta = with lib; {
+    description = "Python library for reading and writing a wide variety of scientific data formats";
+    homepage = "https://hyperspy.org/rosettasciio/";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [
+      hcenge
+      classic-ally
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c513e0309655..9a95a42ca9a9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15368,6 +15368,8 @@ self: super: with self; {
 
   ropper = callPackage ../development/python-modules/ropper { };
 
+  rosettasciio = callPackage ../development/python-modules/rosettasciio { };
+
   rotary-embedding-torch = callPackage ../development/python-modules/rotary-embedding-torch { };
 
   rouge-score = callPackage ../development/python-modules/rouge-score { };
