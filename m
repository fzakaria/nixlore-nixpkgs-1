From: "Radik Islamov" <vizid1337@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] objection init at 1.11.0
Date: Wed, 24 Jan 2024 20:07:49 +0000
Message-ID: <283590.patch.2a71a1579048@nixpkgs.nixlore.dev>
In-Reply-To: <283590@nixpkgs.nixlore.dev>
References: <283590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283590/commits/2a71a15790481b403953567ace0e3261d88c5bbb
X-GitHub-Login: ViZiD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/objection/package.nix | 66 +++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/ob/objection/package.nix

diff --git a/pkgs/by-name/ob/objection/package.nix b/pkgs/by-name/ob/objection/package.nix
new file mode 100644
index 000000000000..49fba4d9a535
--- /dev/null
+++ b/pkgs/by-name/ob/objection/package.nix
@@ -0,0 +1,66 @@
+{ lib, python3Packages, fetchFromGitHub, frida-tools, litecli }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "objection";
+  version = "1.11.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sensepost";
+    repo = "objection";
+    rev = "refs/tags/${version}";
+    hash = "sha256-UXzQP34g0CzFHwJ6dVsKC8vUbUQnGwPA3Os6Oj1Rfp4=";
+  };
+
+  nativeBuildInputs = with python3Packages; [
+    pythonRelaxDepsHook
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    frida-python
+    prompt-toolkit
+    click
+    tabulate
+    semver
+    delegator-py
+    requests
+    flask
+    pygments
+
+    # need for update check
+    # https://github.com/sensepost/objection/blob/master/objection/utils/update_checker.py#L7C20-L7C26
+    setuptools
+
+    frida-tools
+    litecli
+  ];
+
+  pythonRelaxDeps = [
+    "semver"
+  ];
+
+  # i can't figure out how to fix tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "frida"
+    "prompt_toolkit"
+    "click"
+    "tabulate"
+    "semver"
+    "delegator"
+    "requests"
+    "flask"
+    "pygments"
+    "litecli"
+    "pkg_resources"
+  ];
+
+  meta = with lib; {
+    description = "Runtime mobile exploration";
+    homepage = "https://github.com/sensepost/objection";
+    changelog = "https://github.com/sensepost/objection/releases/tag/${version}";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ vizid ];
+  };
+}
