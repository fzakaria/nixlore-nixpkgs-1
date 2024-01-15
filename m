From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wgnlpy: init at 0.1.5
Date: Mon, 15 Jan 2024 13:25:05 +0000
Message-ID: <281134.patch.5588cd1dfeca@nixpkgs.nixlore.dev>
In-Reply-To: <281134@nixpkgs.nixlore.dev>
References: <281134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281134/commits/5588cd1dfeca91fb9369336b70362d554572a87d
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wgnlpy/default.nix         | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/wgnlpy/default.nix

diff --git a/pkgs/development/python-modules/wgnlpy/default.nix b/pkgs/development/python-modules/wgnlpy/default.nix
new file mode 100644
index 000000000000..11cb4e38b046
--- /dev/null
+++ b/pkgs/development/python-modules/wgnlpy/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  cryptography,
+  pyroute2,
+}:
+
+buildPythonPackage rec {
+  pname = "wgnlpy";
+  version = "0.1.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ArgosyLabs";
+    repo = "wgnlpy";
+    rev = "v${version}";
+    hash = "sha256-5XAfBiKx4SqouA57PxmaCb0ea7mT2VeUI1tgnQE/ZwQ=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    cryptography
+    pyroute2
+  ];
+
+  pythonImportsCheck = [
+    "wgnlpy"
+    "wgnlpy.nlas"
+  ];
+
+  meta = {
+    description = "Netlink connector to WireGuard";
+    homepage = "https://github.com/ArgosyLabs/wgnlpy";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ marcel ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9999d745e3ac..4fd1de15c5d1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17678,6 +17678,8 @@ self: super: with self; {
 
   wget = callPackage ../development/python-modules/wget { };
 
+  wgnlpy = callPackage ../development/python-modules/wgnlpy { };
+
   whatthepatch = callPackage ../development/python-modules/whatthepatch { };
 
   wheel = callPackage ../development/python-modules/wheel { };
