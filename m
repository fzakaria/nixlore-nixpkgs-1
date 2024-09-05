From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fdroidserver: move to by-name
Date: Thu, 05 Sep 2024 06:25:27 +0000
Message-ID: <339722.patch.f8fadd0c8a2a@nixpkgs.nixlore.dev>
In-Reply-To: <339722@nixpkgs.nixlore.dev>
References: <339722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339722/commits/f8fadd0c8a2aeb74722100a0ec010d3803ff1fd7
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fd/fdroidserver/package.nix      | 105 +++++++++++++++
 .../tools/fdroidserver/default.nix            | 126 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 105 insertions(+), 128 deletions(-)
 create mode 100644 pkgs/by-name/fd/fdroidserver/package.nix
 delete mode 100644 pkgs/development/tools/fdroidserver/default.nix

diff --git a/pkgs/by-name/fd/fdroidserver/package.nix b/pkgs/by-name/fd/fdroidserver/package.nix
new file mode 100644
index 000000000000..832b2d62cc07
--- /dev/null
+++ b/pkgs/by-name/fd/fdroidserver/package.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  fetchFromGitLab,
+  python3Packages,
+  python3,
+  fetchPypi,
+  apksigner,
+  installShellFiles,
+}:
+
+let
+  version = "2.3a2";
+in
+python3Packages.buildPythonApplication {
+  pname = "fdroidserver";
+  inherit version;
+
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    owner = "fdroid";
+    repo = "fdroidserver";
+    rev = version;
+    hash = "sha256-nsAFBZqxo4XVWU6nBjo2T6VhU8U4I8h/FRXd1L240rk=";
+  };
+
+  pythonRelaxDeps = [
+    "androguard"
+    "pyasn1"
+    "pyasn1-modules"
+  ];
+
+  postPatch = ''
+    substituteInPlace fdroidserver/common.py \
+      --replace-fail "FDROID_PATH = os.path.realpath(os.path.join(os.path.dirname(__file__), '..'))" "FDROID_PATH = '$out/bin'"
+  '';
+
+  preConfigure = ''
+    ${python3.pythonOnBuildForHost.interpreter} setup.py compile_catalog
+  '';
+
+  postInstall = ''
+    patchShebangs gradlew-fdroid
+    install -m 0755 gradlew-fdroid $out/bin
+    installShellCompletion --cmd fdroid \
+      --bash completion/bash-completion
+  '';
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  build-system = with python3Packages; [ babel ];
+
+  dependencies = with python3Packages; [
+    androguard
+    platformdirs
+    clint
+    defusedxml
+    gitpython
+    libcloud
+    mwclient
+    oscrypto
+    paramiko
+    pillow
+    pyasn1
+    pyasn1-modules
+    pycountry
+    python-vagrant
+    pyyaml
+    qrcode
+    requests
+    (ruamel-yaml.overrideAttrs (old: {
+      src = fetchPypi {
+        pname = "ruamel.yaml";
+        version = "0.17.21";
+        hash = "sha256-i3zml6LyEnUqNcGsQURx3BbEJMlXO+SSa1b/P10jt68=";
+      };
+    }))
+    sdkmanager
+    yamllint
+  ];
+
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    "${lib.makeBinPath [ apksigner ]}"
+  ];
+
+  # no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "fdroidserver" ];
+
+  meta = {
+    homepage = "https://gitlab.com/fdroid/fdroidserver";
+    changelog = "https://gitlab.com/fdroid/fdroidserver/-/blob/${version}/CHANGELOG.md";
+    description = "Server and tools for F-Droid, the Free Software repository system for Android";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [
+      linsui
+      jugendhacker
+    ];
+    mainProgram = "fdroid";
+  };
+}
diff --git a/pkgs/development/tools/fdroidserver/default.nix b/pkgs/development/tools/fdroidserver/default.nix
deleted file mode 100644
index 9fce77574484..000000000000
--- a/pkgs/development/tools/fdroidserver/default.nix
+++ /dev/null
@@ -1,126 +0,0 @@
-{
-  lib,
-  fetchFromGitLab,
-  fetchPypi,
-  apksigner,
-  buildPythonApplication,
-  python3,
-  installShellFiles,
-  androguard,
-  babel,
-  clint,
-  defusedxml,
-  gitpython,
-  libcloud,
-  mwclient,
-  oscrypto,
-  paramiko,
-  pillow,
-  platformdirs,
-  pyasn1,
-  pyasn1-modules,
-  pycountry,
-  python-vagrant,
-  pyyaml,
-  qrcode,
-  requests,
-  ruamel-yaml,
-  sdkmanager,
-  yamllint,
-}:
-
-let
-  version = "2.3a2";
-in
-buildPythonApplication {
-  pname = "fdroidserver";
-  inherit version;
-
-  pyproject = true;
-
-  src = fetchFromGitLab {
-    owner = "fdroid";
-    repo = "fdroidserver";
-    rev = version;
-    hash = "sha256-nsAFBZqxo4XVWU6nBjo2T6VhU8U4I8h/FRXd1L240rk=";
-  };
-
-  pythonRelaxDeps = [
-    "androguard"
-    "pyasn1"
-    "pyasn1-modules"
-  ];
-
-  postPatch = ''
-    substituteInPlace fdroidserver/common.py \
-      --replace-fail "FDROID_PATH = os.path.realpath(os.path.join(os.path.dirname(__file__), '..'))" "FDROID_PATH = '$out/bin'"
-  '';
-
-  preConfigure = ''
-    ${python3.pythonOnBuildForHost.interpreter} setup.py compile_catalog
-  '';
-
-  postInstall = ''
-    patchShebangs gradlew-fdroid
-    install -m 0755 gradlew-fdroid $out/bin
-    installShellCompletion --cmd fdroid \
-      --bash completion/bash-completion
-  '';
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  build-system = [ babel ];
-
-  dependencies = [
-    androguard
-    platformdirs
-    clint
-    defusedxml
-    gitpython
-    libcloud
-    mwclient
-    oscrypto
-    paramiko
-    pillow
-    pyasn1
-    pyasn1-modules
-    pycountry
-    python-vagrant
-    pyyaml
-    qrcode
-    requests
-    (ruamel-yaml.overrideAttrs (old: {
-      src = fetchPypi {
-        pname = "ruamel.yaml";
-        version = "0.17.21";
-        hash = "sha256-i3zml6LyEnUqNcGsQURx3BbEJMlXO+SSa1b/P10jt68=";
-      };
-    }))
-    sdkmanager
-    yamllint
-  ];
-
-  makeWrapperArgs = [
-    "--prefix"
-    "PATH"
-    ":"
-    "${lib.makeBinPath [ apksigner ]}"
-  ];
-
-  # no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "fdroidserver" ];
-
-  meta = {
-    homepage = "https://gitlab.com/fdroid/fdroidserver";
-    changelog = "https://gitlab.com/fdroid/fdroidserver/-/blob/${version}/CHANGELOG.md";
-    description = "Server and tools for F-Droid, the Free Software repository system for Android";
-    license = lib.licenses.agpl3Plus;
-    maintainers = with lib.maintainers; [
-      linsui
-      jugendhacker
-    ];
-    mainProgram = "fdroid";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a90940e27094..b5c01af7dc65 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5021,8 +5021,6 @@ with pkgs;
 
   fdroidcl = pkgs.callPackage ../development/mobile/fdroidcl { };
 
-  fdroidserver = python3Packages.callPackage ../development/tools/fdroidserver { };
-
   fedimint = callPackage ../by-name/fe/fedimint/package.nix {
     inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
   };
