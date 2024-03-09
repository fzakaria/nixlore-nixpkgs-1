From: "Ulysses Zhan" <ulysseszhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] everest-mons: init at 2.0.0
Date: Sat, 09 Mar 2024 03:50:02 +0000
Message-ID: <294416.patch.880b07148476@nixpkgs.nixlore.dev>
In-Reply-To: <294416@nixpkgs.nixlore.dev>
References: <294416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294416/commits/880b071484767b643d42987e1e83111582a08374
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/everest-mons/package.nix | 47 ++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ev/everest-mons/package.nix

diff --git a/pkgs/by-name/ev/everest-mons/package.nix b/pkgs/by-name/ev/everest-mons/package.nix
new file mode 100644
index 000000000000..82054c21cb2c
--- /dev/null
+++ b/pkgs/by-name/ev/everest-mons/package.nix
@@ -0,0 +1,47 @@
+{ lib
+, fetchPypi
+, python3Packages
+} :
+
+python3Packages.buildPythonApplication rec {
+  pname = "everest-mons";
+  version = "2.0.0";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "mons";
+    hash = "sha256-E1yBTwZ4T2C3sXoLGz0kAcvas0q8tO6Aaiz3SHrT4ZE=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
+  pyproject = true;
+  dependencies = with python3Packages; [
+    dnfile
+    pefile
+    click
+    tqdm
+    xxhash
+    pyyaml
+    urllib3
+    platformdirs
+  ];
+
+  pythonImportsCheck = [ "mons" ];
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+  ];
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
+  meta = with lib; {
+    homepage = "https://mons.coloursofnoise.ca/";
+    description = "A commandline Everest installer and mod manager for Celeste";
+    license = licenses.mit;
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    mainProgram = "mons";
+  };
+}
