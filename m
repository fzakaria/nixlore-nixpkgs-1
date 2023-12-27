From: "t4ccer" <t4ccer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.crcelk: init at 1.3
Date: Wed, 27 Dec 2023 14:58:43 +0000
Message-ID: <277125.patch.41f8739089f2@nixpkgs.nixlore.dev>
In-Reply-To: <277125@nixpkgs.nixlore.dev>
References: <277125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277125/commits/41f8739089f2ad67798dd2b526dd57ac0551652a
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/crcelk/default.nix         | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/crcelk/default.nix

diff --git a/pkgs/development/python-modules/crcelk/default.nix b/pkgs/development/python-modules/crcelk/default.nix
new file mode 100644
index 000000000000..a2eb054e1482
--- /dev/null
+++ b/pkgs/development/python-modules/crcelk/default.nix
@@ -0,0 +1,28 @@
+{ buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, lib
+}:
+
+buildPythonPackage rec {
+  pname = "crcelk";
+  version = "1.3";
+
+  src = fetchFromGitHub {
+    owner = "zeroSteiner";
+    repo = "crcelk";
+    rev = "v${version}";
+    hash = "sha256-eJt0qcG0ejTQJyjOSi6Au2jH801KOMnk7f6cLbd7ADw=";
+  };
+
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "crcelk" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/zeroSteiner/crcelk";
+    description = "An updated fork of the CrcMoose module for recent versions of Python";
+    license = licenses.mit;
+    maintainers = with maintainers; [ t4ccer ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 34a8f1c78313..a41f52824d61 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2400,6 +2400,8 @@ self: super: with self; {
 
   crccheck = callPackage ../development/python-modules/crccheck { };
 
+  crcelk = callPackage ../development/python-modules/crcelk { };
+
   crcmod = callPackage ../development/python-modules/crcmod { };
 
   credstash = callPackage ../development/python-modules/credstash { };
