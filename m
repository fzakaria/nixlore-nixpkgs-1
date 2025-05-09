From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fromager: init at 0.46.1
Date: Fri, 09 May 2025 13:17:15 +0000
Message-ID: <405570.patch.f54c283e96c0@nixpkgs.nixlore.dev>
In-Reply-To: <405570@nixpkgs.nixlore.dev>
References: <405570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405570/commits/f54c283e96c02cb8ee8710205cd1d1d249ac15d9
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 pkgs/by-name/fr/fromager/package.nix | 62 ++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/fr/fromager/package.nix

diff --git a/pkgs/by-name/fr/fromager/package.nix b/pkgs/by-name/fr/fromager/package.nix
new file mode 100644
index 000000000000..76ce0dd60272
--- /dev/null
+++ b/pkgs/by-name/fr/fromager/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "fromager";
+  version = "0.46.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "python-wheel-build";
+    repo = "fromager";
+    tag = version;
+    hash = "sha256-SBb5gWV8/t3oRAR2R5T72DW1LKrxXXH6yho9l7agsNI=";
+  };
+
+  build-system = with python3.pkgs; [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = with python3.pkgs; [
+    click
+    elfdeps
+    html5lib
+    packaging
+    pkginfo
+    psutil
+    pydantic
+    pyproject-hooks
+    pyyaml
+    requests
+    resolvelib
+    rich
+    setuptools
+    stevedore
+    tomlkit
+    tqdm
+    virtualenv
+    wheel
+  ];
+
+  nativeCheckInputs = with python3.pkgs; [
+    pytestCheckHook
+    requests-mock
+    twine
+  ];
+
+  pythonImportsCheck = [
+    "fromager"
+  ];
+
+  meta = {
+    description = "Wheel maker";
+    homepage = "https://pypi.org/project/fromager/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ booxter ];
+    mainProgram = "fromager";
+  };
+}
