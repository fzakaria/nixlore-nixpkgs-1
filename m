From: "Valentine Briese" <valentinegb@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pywidevine: init at 1.8.0
Date: Sat, 24 May 2025 01:58:50 +0000
Message-ID: <410377.patch.57b8642e5837@nixpkgs.nixlore.dev>
In-Reply-To: <410377@nixpkgs.nixlore.dev>
References: <410377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410377/commits/57b8642e583742cbb7493d81483613148d0fc359
X-GitHub-Login: valentinegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pywidevine/default.nix     | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/pywidevine/default.nix

diff --git a/pkgs/development/python-modules/pywidevine/default.nix b/pkgs/development/python-modules/pywidevine/default.nix
new file mode 100644
index 000000000000..f1958eb355fe
--- /dev/null
+++ b/pkgs/development/python-modules/pywidevine/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
+  pyyaml,
+  unidecode,
+  click,
+  protobuf4,
+  pycryptodome,
+  pymp4,
+  requests,
+}:
+buildPythonPackage rec {
+  pname = "pywidevine";
+  version = "1.8.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-wU8/4oZEc0FrnKpz2aISUaAtchOObVTYwaP0S3prBck=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    pyyaml
+    unidecode
+    click
+    protobuf4
+    pycryptodome
+    pymp4
+    requests
+  ];
+
+  meta = {
+    description = "Python implementation of Google's Widevine DRM CDM";
+    homepage = "https://github.com/devine-dl/pywidevine";
+    changelog = "https://github.com/devine-dl/pywidevine/releases/tag/v${version}";
+    license = with lib.licenses; [ gpl3Only ];
+    maintainers = with lib.maintainers; [ valentinegb ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3e37f49fd5c8..0582ca01f149 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14636,6 +14636,8 @@ self: super: with self; {
 
   pywfa = callPackage ../development/python-modules/pywfa { };
 
+  pywidevine = callPackage ../development/python-modules/pywidevine { };
+
   pywikibot = callPackage ../development/python-modules/pywikibot { };
 
   pywilight = callPackage ../development/python-modules/pywilight { };
