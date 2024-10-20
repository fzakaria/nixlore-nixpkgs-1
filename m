From: "PapayaJackal" <145766029+PapayaJackal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python312Packages.nskeyedunarchiver: init at 1.2
Date: Sun, 20 Oct 2024 18:37:03 +0000
Message-ID: <350078.patch.9735bd84e917@nixpkgs.nixlore.dev>
In-Reply-To: <350078@nixpkgs.nixlore.dev>
References: <350078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350078/commits/9735bd84e91757993eb987bb6da387727a31d6cd
X-GitHub-Login: PapayaJackal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nskeyedunarchiver/default.nix             | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/nskeyedunarchiver/default.nix

diff --git a/pkgs/development/python-modules/nskeyedunarchiver/default.nix b/pkgs/development/python-modules/nskeyedunarchiver/default.nix
new file mode 100644
index 000000000000..ed4e5ac35f5c
--- /dev/null
+++ b/pkgs/development/python-modules/nskeyedunarchiver/default.nix
@@ -0,0 +1,29 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "nskeyedunarchiver";
+  version = "1.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "NSKeyedUnArchiver";
+    hash = "sha256-OZWPGH8ggYYKxeg6CGyft6ZM9Yx/43z7YylzXlQcTVg=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "NSKeyedUnArchiver" ];
+
+  meta = {
+    description = "Unserializes plist data into a usable Python dict";
+    homepage = "https://github.com/avibrazil/NSKeyedUnArchiver";
+    license = lib.licenses.bsdOriginal;
+    maintainers = with lib.maintainers; [ PapayaJackal ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a482dda86745..cb586ac247a0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9105,6 +9105,8 @@ self: super: with self; {
 
   nsapi = callPackage ../development/python-modules/nsapi { };
 
+  nskeyedunarchiver = callPackage ../development/python-modules/nskeyedunarchiver { };
+
   ntc-templates = callPackage ../development/python-modules/ntc-templates { };
 
   ntplib = callPackage ../development/python-modules/ntplib { };
