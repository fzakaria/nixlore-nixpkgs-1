From: "sh4k0" <carlofedep@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages: add tensorpotential
Date: Fri, 27 Jun 2025 12:30:11 +0000
Message-ID: <420514.patch.cb0ab3f61158@nixpkgs.nixlore.dev>
In-Reply-To: <420514@nixpkgs.nixlore.dev>
References: <420514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420514/commits/cb0ab3f61158ae739d8b6bef348a7e0ca56de1f2
X-GitHub-Login: sh4k095
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tensorpotential/default.nix               | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/tensorpotential/default.nix

diff --git a/pkgs/development/python-modules/tensorpotential/default.nix b/pkgs/development/python-modules/tensorpotential/default.nix
new file mode 100644
index 000000000000..f9d278fc0355
--- /dev/null
+++ b/pkgs/development/python-modules/tensorpotential/default.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  pythonOlder,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "tensorpotential";
+  version = "0.5.1";
+  setuptools = true;
+
+  src = fetchFromGitHub {
+    owner = "ICAMS";
+    repo = "grace-tensorpotential";
+    rev = "0.5.1";
+    hash = "sha256-nVIHW2aiV79Ul07lqt/juGc8oPYJUeb7TLtqMyOQjGs=";
+  };
+
+  meta = with lib; {
+    description = "GRACE models and gracemaker (as implemented in TensorPotential package)";
+    homepage = "https://github.com/ICAMS/grace-tensorpotential";
+    changelog = "https://github.com/ICAMS/grace-tensorpotential/releases/tag/${version}";
+    license = with licenses; [ gpl2Only ];
+    maintainers = with maintainers; [ sh4k0 ];
+  };
+}
