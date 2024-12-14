From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] python3Packages.opencc-python-reimplemented: init at 0-unstable-2023-02-11
Date: Sat, 14 Dec 2024 08:52:49 +0000
Message-ID: <365139.patch.8d2939690215@nixpkgs.nixlore.dev>
In-Reply-To: <365139@nixpkgs.nixlore.dev>
References: <365139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365139/commits/8d29396902154c550b3c18684762fd5e411ae1bc
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../opencc-python-reimplemented/default.nix   | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/opencc-python-reimplemented/default.nix

diff --git a/pkgs/development/python-modules/opencc-python-reimplemented/default.nix b/pkgs/development/python-modules/opencc-python-reimplemented/default.nix
new file mode 100644
index 000000000000..dedca68e1ab1
--- /dev/null
+++ b/pkgs/development/python-modules/opencc-python-reimplemented/default.nix
@@ -0,0 +1,24 @@
+{
+  fetchFromGitHub,
+  lib,
+  buildPythonPackage,
+}:
+buildPythonPackage rec {
+  pname = "opencc-python-reimplemented";
+  version = "0-unstable-2023-02-11";
+  src = fetchFromGitHub {
+    owner = "yichen0831";
+    repo = "opencc-python";
+    rev = "b85452e384a3650109809fe5fefacb2ae4fe89d2";
+    hash = "sha256-47BW23SmZcSfjrEhUd7hIUAt451Ci2n8MEMaL0ngb04=";
+  };
+
+  pythonImportsCheck = [ "opencc" ];
+
+  meta = {
+    maintainers = with lib.maintainers; [ xddxdd ];
+    description = "OpenCC made with Python";
+    homepage = "https://github.com/yichen0831/opencc-python";
+    license = with lib.licenses; [ asl20 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 299f1fb6e558..7787050fd0a4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10209,6 +10209,8 @@ self: super: with self; {
 
   openapi-core = callPackage ../development/python-modules/openapi-core { };
 
+  opencc-python-reimplemented = callPackage ../development/python-modules/opencc-python-reimplemented { };
+
   opentype-feature-freezer = callPackage ../development/python-modules/opentype-feature-freezer { };
 
   openusd = callPackage ../development/python-modules/openusd {
