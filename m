From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pyloggermanager: init at 0.1.4
Date: Sat, 17 Aug 2024 21:05:43 +0000
Message-ID: <335463.patch.b4d58aeade80@nixpkgs.nixlore.dev>
In-Reply-To: <335463@nixpkgs.nixlore.dev>
References: <335463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335463/commits/b4d58aeade80376442ca71ae1175850428c7b4d7
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyloggermanager/default.nix               | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyloggermanager/default.nix

diff --git a/pkgs/development/python-modules/pyloggermanager/default.nix b/pkgs/development/python-modules/pyloggermanager/default.nix
new file mode 100644
index 000000000000..827f826c99e2
--- /dev/null
+++ b/pkgs/development/python-modules/pyloggermanager/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+  pycolorecho,
+}:
+
+buildPythonPackage rec {
+  pname = "pyloggermanager";
+  version = "0.1.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "coldsofttech";
+    repo = "pyloggermanager";
+    rev = version;
+    hash = "sha256-1hfcmMLH2d71EV71ExKqjZ7TMcqVd1AQrEwJhmEWOVU=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ pycolorecho ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "pyloggermanager" ];
+
+  meta = {
+    description = "Logging framework for Python applications";
+    homepage = "https://github.com/coldsofttech/pyloggermanager";
+    changelog = "https://github.com/coldsofttech/pyloggermanager/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ShamrockLee ];
+  };
+}
