From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.varname: init at 0.8.1
Date: Sun, 02 Feb 2025 21:39:55 +0000
Message-ID: <378941.patch.78d310bfba44@nixpkgs.nixlore.dev>
In-Reply-To: <378941@nixpkgs.nixlore.dev>
References: <378941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378941/commits/78d310bfba4447f7b5b3fc585d42562d41a3d74c
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/varname/default.nix        | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/varname/default.nix

diff --git a/pkgs/development/python-modules/varname/default.nix b/pkgs/development/python-modules/varname/default.nix
new file mode 100644
index 000000000000..e67efddec616
--- /dev/null
+++ b/pkgs/development/python-modules/varname/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  poetry-core,
+  asttokens,
+  executing,
+  pure-eval,
+}:
+
+buildPythonPackage rec {
+  pname = "varname";
+  version = "0.14.0";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-NThGd+CDICpgqO0Y/zNgIOXQF8+NwWkdCUhVOcRao4s=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace "poetry.masonry.api" "poetry.core.masonry.api"
+  '';
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    asttokens
+    executing
+    pure-eval
+  ];
+
+  pythonImportsCheck = [ "varname" ];
+
+  meta = {
+    description = "Reactive logging";
+    homepage = "https://github.com/pwwang/python-varname";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ veprbl ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 38ae459769ed..f0bb917d4e2d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17834,6 +17834,8 @@ self: super: with self; {
 
   vat-moss = callPackage ../development/python-modules/vat-moss { };
 
+  varname = callPackage ../development/python-modules/varname { };
+
   vbuild = callPackage ../development/python-modules/vbuild { };
 
   vcard = callPackage ../development/python-modules/vcard { };
