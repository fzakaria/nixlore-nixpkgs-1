From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] fromager: init at 0.46.1
Date: Wed, 14 May 2025 10:23:47 +0000
Message-ID: <406990.patch.1f3a25bed312@nixpkgs.nixlore.dev>
In-Reply-To: <406990@nixpkgs.nixlore.dev>
References: <406990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406990/commits/1f3a25bed312f3924d15ed8523c67cc8bd637d01
X-GitHub-Login: chillcicada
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
