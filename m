From: "Oleksii Dorozhkin" <oleksii.dorozhkin@getflowbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.jupyterlab-execute-time: init at 3.1.2
Date: Fri, 31 May 2024 19:50:30 +0000
Message-ID: <316237.patch.806a3556e04c@nixpkgs.nixlore.dev>
In-Reply-To: <316237@nixpkgs.nixlore.dev>
References: <316237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316237/commits/806a3556e04c070160045bc6caba0f3bcf319a42
X-GitHub-Login: vglfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../jupyterlab-execute-time/default.nix       | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/jupyterlab-execute-time/default.nix

diff --git a/pkgs/development/python-modules/jupyterlab-execute-time/default.nix b/pkgs/development/python-modules/jupyterlab-execute-time/default.nix
new file mode 100644
index 000000000000..ae14143627ef
--- /dev/null
+++ b/pkgs/development/python-modules/jupyterlab-execute-time/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, jupyterlab
+, jupyter-packaging
+}:
+
+buildPythonPackage rec {
+  pname = "jupyterlab-execute-time";
+  version = "3.1.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "jupyterlab_execute_time";
+    inherit version;
+    hash = "sha256-DiyGsoNXXh+ieMfpSrA6A/5c0ftNV9Ygs9Tl2/VEdbk=";
+  };
+
+  # jupyterlab is required to build from source but we use the pre-build package
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace '"jupyterlab~=4.0.0"' ""
+  '';
+
+  nativeBuildInputs = [
+    jupyterlab
+    jupyter-packaging
+  ];
+
+  # has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "jupyterlab_execute_time" ];
+
+  meta = with lib; {
+    description = "A JupyterLab extension for displaying cell timings";
+    homepage = "https://github.com/deshaw/jupyterlab-execute-time";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ vglfr ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 739e2c577792..0cf499ad750e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6242,6 +6242,8 @@ self: super: with self; {
 
   jupyterlab = callPackage ../development/python-modules/jupyterlab { };
 
+  jupyterlab-execute-time = callPackage ../development/python-modules/jupyterlab-execute-time { };
+
   jupyterlab-git = callPackage ../development/python-modules/jupyterlab-git { };
 
   jupyterlab-pygments = callPackage ../development/python-modules/jupyterlab-pygments { };
