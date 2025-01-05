From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.commonregex: init at 1.5.4
Date: Sun, 05 Jan 2025 18:31:33 +0000
Message-ID: <371213.patch.12672f38a154@nixpkgs.nixlore.dev>
In-Reply-To: <371213@nixpkgs.nixlore.dev>
References: <371213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371213/commits/12672f38a1547c4e6af1f32a3c0c3196b87d0804
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/commonregex/default.nix    | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/commonregex/default.nix

diff --git a/pkgs/development/python-modules/commonregex/default.nix b/pkgs/development/python-modules/commonregex/default.nix
new file mode 100644
index 000000000000..7075fc7322e8
--- /dev/null
+++ b/pkgs/development/python-modules/commonregex/default.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "commonregex";
+  version = "1.5.4";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-JxUwZ4rYr1PA6MIzp2JZeWnoRtACnxIhWsF4eR894KU=";
+  };
+
+  build-system = [ setuptools ];
+
+  meta = with lib; {
+    description = "A collection of common regular expressions bundled with an easy to use interface";
+    homepage = "https://github.com/madisonmay/CommonRegex";
+    maintainers = with maintainers; [ k900 ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index abac140b6209..26d7552ac57c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2568,6 +2568,8 @@ self: super: with self; {
 
   commonmark = callPackage ../development/python-modules/commonmark { };
 
+  commonregex = callPackage ../development/python-modules/commonregex { };
+
   complycube = callPackage ../development/python-modules/complycube { };
 
   compreffor = callPackage ../development/python-modules/compreffor { };
