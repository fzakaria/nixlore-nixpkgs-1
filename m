From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pyppeteer-stealth: init at 2.7.4
Date: Wed, 25 Jun 2025 15:33:03 +0000
Message-ID: <419929.patch.57563e423044@nixpkgs.nixlore.dev>
In-Reply-To: <419929@nixpkgs.nixlore.dev>
References: <419929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419929/commits/57563e4230441cd3a37a9738844d247b09b41861
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../pyppeteer-stealth/default.nix             | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyppeteer-stealth/default.nix

diff --git a/pkgs/development/python-modules/pyppeteer-stealth/default.nix b/pkgs/development/python-modules/pyppeteer-stealth/default.nix
new file mode 100644
index 000000000000..d3795b643289
--- /dev/null
+++ b/pkgs/development/python-modules/pyppeteer-stealth/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  python,
+  fetchFromGitHub,
+  buildPythonPackage,
+}:
+buildPythonPackage {
+  pname = "pyppeteer-stealth";
+  # https://pypi.org/project/pyppeteer-stealth/#history
+  version = "2.7.4";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "MeiK2333";
+    repo = "pyppeteer_stealth";
+    rev = "0f04fcfbf596052bbbe102d5e68f82956af57338";
+    hash = "sha256-/Ja51TicRytMrL3z/kultuQjhlq3m7IHU/CLY3EqdN8=";
+  };
+
+  pythonImportsCheck = [ "pyppeteer_stealth" ];
+
+  propagatedBuildInputs = [ python.pkgs.pyppeteer ];
+
+  meta = {
+    description = "Pyppeteer stealth";
+    homepage = "https://github.com/MeiK2333/pyppeteer_stealth";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ phanirithvij ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 16eb91fa6f3f..80e9a9ad2527 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14139,6 +14139,8 @@ self: super: with self; {
 
   pyppeteer-ng = callPackage ../development/python-modules/pyppeteer-ng { };
 
+  pyppeteer-stealth = callPackage ../development/python-modules/pyppeteer-stealth { };
+
   pyppmd = callPackage ../development/python-modules/pyppmd { };
 
   pyprecice = callPackage ../development/python-modules/pyprecice {
