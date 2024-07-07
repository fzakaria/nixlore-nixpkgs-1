From: "tahanonu" <tochipreciousahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] changeme: init at 1.2.3
Date: Sun, 07 Jul 2024 06:23:25 +0000
Message-ID: <325188.patch.e04f1a7f3d60@nixpkgs.nixlore.dev>
In-Reply-To: <325188@nixpkgs.nixlore.dev>
References: <325188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325188/commits/e04f1a7f3d606a7cfe4e0a2b5fae04f7dc121403
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Releases: https://github.com/ztgrace/changeme/releases/tag/v1.2.3
---
 pkgs/by-name/ch/changeme/package.nix | 93 ++++++++++++++++++++++++++++
 1 file changed, 93 insertions(+)
 create mode 100755 pkgs/by-name/ch/changeme/package.nix

diff --git a/pkgs/by-name/ch/changeme/package.nix b/pkgs/by-name/ch/changeme/package.nix
new file mode 100755
index 000000000000..b298eb81840a
--- /dev/null
+++ b/pkgs/by-name/ch/changeme/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python3Packages,
+  makeWrapper,
+  installShellFiles,
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "changeme";
+  version = "1.2.3";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "ztgrace";
+    repo = "changeme";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-nVHod8xEW05r3ZKfB3OkN2EMGWjfCSA9vOgx+J2OrFI=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    installShellFiles
+  ];
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    responses
+    cerberus
+    mock-ssh-server
+    jinja2
+    logutils
+    lxml
+    netaddr
+    nose
+    paramiko
+    psycopg2
+    pymongo
+    pyodbc
+    pysnmp
+    python-libnmap
+    python-memcached
+    pyyaml
+    redis
+    rfc3339-validator
+    requests
+    selenium
+    shodan
+    sqlalchemy
+    tabulate
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytest-responses
+    pytest-mock
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    # allow to find the module helper during the test run
+    export PYTHONPATH=$PYTHONPATH:$PWD/tests
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,share/changeme}
+    cp -R * $out/share/changeme
+    installManPage changeme.1
+
+    runHook postInstall
+  '';
+
+  fixupPhase = ''
+    runHook preFixup
+
+    makeWrapper "${python3Packages.python.interpreter}" "$out/bin/changeme" \
+      --set PYTHONPATH "$out/share/changeme/changeme.py" \
+      --add-flags "$out/share/changeme/changeme.py"
+
+    runHook postFixup
+  '';
+
+  meta = {
+    description = "Default credential scanner";
+    homepage = "https://github.com/ztgrace/changeme";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ tochiaha ];
+    mainProgram = "changeme";
+  };
+}
