From: "sudoforge" <no-reply@sudoforge.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdformat-gfm-alerts: add initial package at v1.0.1
Date: Sat, 03 Aug 2024 18:00:41 +0000
Message-ID: <332038.patch.89bd6b20cb4f@nixpkgs.nixlore.dev>
In-Reply-To: <332038@nixpkgs.nixlore.dev>
References: <332038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332038/commits/89bd6b20cb4fa9397b140fa446bba651c91b309f
X-GitHub-Login: sudoforge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mdformat-gfm-alerts/default.nix           | 49 +++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/mdformat-gfm-alerts/default.nix

diff --git a/pkgs/development/python-modules/mdformat-gfm-alerts/default.nix b/pkgs/development/python-modules/mdformat-gfm-alerts/default.nix
new file mode 100644
index 000000000000..57b464d5db8e
--- /dev/null
+++ b/pkgs/development/python-modules/mdformat-gfm-alerts/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  flit,
+  markdown-it-py,
+  mdformat,
+  mdit-py-plugins,
+  pipx,
+  pythonOlder,
+  tox,
+}:
+
+buildPythonPackage rec {
+  pname = "mdformat-gfm-alerts";
+  version = "1.0.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8.5";
+
+  src = fetchFromGitHub {
+    owner = "KyleKing";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-2EYdNCyS1LxcEnCXkOugAAGx5XLWV4cWTNkXjR8RVQo=";
+  };
+
+  nativeBuildInputs = [
+    flit
+    pipx
+  ];
+
+  propagatedBuildInputs = [
+    markdown-it-py
+    mdformat
+    mdit-py-plugins
+  ];
+
+  nativeCheckInputs = [ tox ];
+
+  pythonImportsCheck = [ "mdformat_gfm_alerts" ];
+
+  meta = with lib; {
+    description = "Mdformat plugin for Alerts in GitHub Flavored Markdown";
+    homepage = "https://github.com/KyleKing/${pname}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ sudoforge ];
+  };
+}
