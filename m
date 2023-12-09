From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python.pkgs.pyautocorpus: init at 0.1.12
Date: Sat, 09 Dec 2023 10:04:36 +0000
Message-ID: <273104.patch.c77512a11b08@nixpkgs.nixlore.dev>
In-Reply-To: <273104@nixpkgs.nixlore.dev>
References: <273104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273104/commits/c77512a11b08a5afa427eab67612b6e2505d2c1e
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyautocorpus/default.nix   | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyautocorpus/default.nix

diff --git a/pkgs/development/python-modules/pyautocorpus/default.nix b/pkgs/development/python-modules/pyautocorpus/default.nix
new file mode 100644
index 000000000000..2f63544340ee
--- /dev/null
+++ b/pkgs/development/python-modules/pyautocorpus/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, pythonOlder
+, pcre
+}:
+
+buildPythonPackage rec {
+  pname = "pyautocorpus";
+  version = "0.1.12";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-FGkRsmXrTncenUlRb/ZakaTyVGTjZozqb4iF8tKYrVE=";
+  };
+
+  buildInputs = [
+    pcre
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/seanmacavaney/pyautocorpus";
+    license = licenses.mit;
+    description = "A python interface to the AutoCorpus library";
+    maintainers = [ maintainers.gm6k ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a33be73fdec2..65931b8aa252 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9958,6 +9958,8 @@ self: super: with self; {
 
   pyaussiebb = callPackage ../development/python-modules/pyaussiebb { };
 
+  pyautocorpus = callPackage ../development/python-modules/pyautocorpus { };
+
   pyautogui = callPackage ../development/python-modules/pyautogui { };
 
   pyavm = callPackage ../development/python-modules/pyavm { };
