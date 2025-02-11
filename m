From: "Hendrik Sokolowski" <hensoko@gssws.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyforked-daapd: init at 0.1.14
Date: Tue, 11 Feb 2025 11:29:01 +0000
Message-ID: <381137.patch.f76b6f359f6c@nixpkgs.nixlore.dev>
In-Reply-To: <381137@nixpkgs.nixlore.dev>
References: <381137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381137/commits/f76b6f359f6c7acad603e830f1b6f3d9df67bcb6
X-GitHub-Login: hensoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyforked-daapd/default.nix | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyforked-daapd/default.nix

diff --git a/pkgs/development/python-modules/pyforked-daapd/default.nix b/pkgs/development/python-modules/pyforked-daapd/default.nix
new file mode 100644
index 000000000000..7fbcfb9dcdbb
--- /dev/null
+++ b/pkgs/development/python-modules/pyforked-daapd/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  aiohttp,
+}:
+
+buildPythonPackage rec {
+  pname = "pyforked-daapd";
+  version = "0.1.14";
+
+  src = fetchFromGitHub {
+    owner = "uvjustin";
+    repo = "pyforked-daapd";
+    tag = "v${version}";
+    hash = "sha256-dPDhBe/CEslgEomt5HgAf4nbW0izXM5fSNRe96ULYlg=";
+  };
+
+  dependencies = [
+    aiohttp
+  ];
+
+  pythonImportsCheck = [
+    "pyforked_daapd"
+  ];
+
+  meta = {
+    description = "Library to interface with an Owntone server";
+    homepage = "https://github.com/uvjustin/pyforked-daapd";
+    changelog = "https://github.com/uvjustin/pyforked-daapd/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      hensoko
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a564d1c2433a..4d410398b98a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12264,6 +12264,8 @@ self: super: with self; {
 
   pyfnip = callPackage ../development/python-modules/pyfnip { };
 
+  pyforked-daapd = callPackage ../development/python-modules/pyforked-daapd { };
+
   pyformlang = callPackage ../development/python-modules/pyformlang { };
 
   pyfreedompro = callPackage ../development/python-modules/pyfreedompro { };
