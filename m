From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.types-xxhash: init at 3.0.5.2
Date: Tue, 17 Dec 2024 20:44:28 +0000
Message-ID: <365989.patch.51878280bc27@nixpkgs.nixlore.dev>
In-Reply-To: <365989@nixpkgs.nixlore.dev>
References: <365989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365989/commits/51878280bc270f29f72d2a1e786cbb173d25b72d
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/types-xxhash/default.nix   | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/types-xxhash/default.nix

diff --git a/pkgs/development/python-modules/types-xxhash/default.nix b/pkgs/development/python-modules/types-xxhash/default.nix
new file mode 100644
index 000000000000..43f658c497fd
--- /dev/null
+++ b/pkgs/development/python-modules/types-xxhash/default.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "types-xxhash";
+  version = "3.0.5.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-mfJ/CvFGvrovEIZ30reYCv6N33NZtEUYG/xxOdt2SC4=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  meta = {
+    description = "Typing stubs for xxhash";
+    homepage = "https://pypi.org/project/types-xxhash";
+    changelog = "https://github.com/typeshed-internal/stub_uploader/blob/main/data/changelogs/xxhash.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nim65s ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 18f810e5aa27..0b82d933df10 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17289,6 +17289,8 @@ self: super: with self; {
 
   types-urllib3 = callPackage ../development/python-modules/types-urllib3 { };
 
+  types-xxhash = callPackage ../development/python-modules/types-xxhash { };
+
   typesentry = callPackage ../development/python-modules/typesentry { };
 
   typeshed-client = callPackage ../development/python-modules/typeshed-client { };
