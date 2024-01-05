From: "esthromeris" <esthromeris@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.pre-commit-poetry-export: init at 0.1.2
Date: Fri, 05 Jan 2024 10:17:41 +0000
Message-ID: <278911.patch.5adfea5dce10@nixpkgs.nixlore.dev>
In-Reply-To: <278911@nixpkgs.nixlore.dev>
References: <278911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278911/commits/5adfea5dce10afbc67bd35f13e46524786124a31
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pre-commit-poetry-export/default.nix      | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/pre-commit-poetry-export/default.nix

diff --git a/pkgs/development/python-modules/pre-commit-poetry-export/default.nix b/pkgs/development/python-modules/pre-commit-poetry-export/default.nix
new file mode 100644
index 000000000000..dcf13f295c73
--- /dev/null
+++ b/pkgs/development/python-modules/pre-commit-poetry-export/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, python3
+, fetchPypi
+}:
+
+python3.pkgs.buildPythonPackage rec {
+  pname = "pre-commit-poetry-export";
+  version = "0.1.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-gA1X31/5bG3P8cr2+PiLsIvQT1AXoSXpTOngXqJ+YLg=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace poetry.masonry.api poetry.core.masonry.api \
+      --replace "poetry>=0.12" "poetry-core>=0.12"
+  '';
+
+
+  nativeBuildInputs = [
+    python3.pkgs.poetry-core
+  ];
+
+  pythonImportsCheck = [ "pre_commit_poetry_export" ];
+
+  meta = with lib; {
+    description = "Pre-commit hook to keep requirements.txt updated";
+    homepage = "https://pypi.org/project/pre-commit-poetry-export/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ TheBrainScrambler ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6d38976064ce..7360f1fe5fe8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9746,6 +9746,8 @@ self: super: with self; {
 
   pre-commit-hooks = callPackage ../development/python-modules/pre-commit-hooks { };
 
+  pre-commit-poetry-export = callPackage ../development/python-modules/pre-commit-poetry-export { };
+
   preggy = callPackage ../development/python-modules/preggy { };
 
   premailer = callPackage ../development/python-modules/premailer { };
