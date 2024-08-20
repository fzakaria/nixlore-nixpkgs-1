From: "Jason Odoom" <jasonodoom@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.reprint: init at 0.6.0
Date: Tue, 20 Aug 2024 06:05:27 +0000
Message-ID: <336002.patch.fb54db155dee@nixpkgs.nixlore.dev>
In-Reply-To: <336002@nixpkgs.nixlore.dev>
References: <336002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336002/commits/fb54db155deef7415c6cae01b4113bffc8b320b6
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/reprint/default.nix        | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/reprint/default.nix

diff --git a/pkgs/development/python-modules/reprint/default.nix b/pkgs/development/python-modules/reprint/default.nix
new file mode 100644
index 000000000000..5981e3abb4b2
--- /dev/null
+++ b/pkgs/development/python-modules/reprint/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  colorama,
+  six,
+}:
+
+buildPythonPackage rec {
+  pname = "reprint";
+  version = "0.6.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Yinzo";
+    repo = "reprint";
+    rev = "${version}";
+    hash = "sha256-99FC12LcvvRRwNAxDSvWo9vRYmieL0JHSaCJqO/UGEs=";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "'backports.shutil_get_terminal_size', " ""
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    colorama
+    six
+  ];
+
+  pythonImportsCheck = [
+    "reprint"
+  ];
+
+  meta = {
+    description = "Module for binding variables and refreshing multi-line output in terminal";
+    homepage = "https://github.com/Yinzo/reprint";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      jasonodoom
+      jleightcap
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ba510ef77cf0..5ccbaf8226a8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13574,6 +13574,8 @@ self: super: with self; {
 
   reproject = callPackage ../development/python-modules/reproject { };
 
+  reprint = callPackage ../development/python-modules/reprint { };
+
   reprshed = callPackage ../development/python-modules/reprshed { };
 
   reptor = callPackage ../development/python-modules/reptor { };
