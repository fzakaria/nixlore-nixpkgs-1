From: "Asier Armenteros" <me@exploitoverload.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] objection: init at 1.11.0-unstable-2024-09-13
Date: Fri, 11 Oct 2024 13:40:24 +0000
Message-ID: <347930.patch.8f2eb9bab855@nixpkgs.nixlore.dev>
In-Reply-To: <347930@nixpkgs.nixlore.dev>
References: <347930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347930/commits/8f2eb9bab85595d6c88e83159acd58a48c7f0d82
X-GitHub-Login: exploitoverload
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/by-name/ob/objection/package.nix | 61 +++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/ob/objection/package.nix

diff --git a/pkgs/by-name/ob/objection/package.nix b/pkgs/by-name/ob/objection/package.nix
new file mode 100644
index 000000000000..4d09a3cf8252
--- /dev/null
+++ b/pkgs/by-name/ob/objection/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  litecli,
+  frida-tools,
+  androidenv,
+}:
+
+let
+  buildToolsVersion = "35.0.0";
+  androidComposition = androidenv.composeAndroidPackages {
+    buildToolsVersions = [ buildToolsVersion ];
+  };
+in
+python3.pkgs.buildPythonApplication rec {
+  pname = "objection";
+  version = "1.11.0-unstable-2024-09-13";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sensepost";
+    repo = "objection";
+    rev = "5f22e0acf7dd8fb9d3c1610629339e4fd422557d";
+    hash = "sha256-kLv13N6YcUYfLG6VXW2aBmkm+9bEkTQjqqGjOiRo8b8=";
+  };
+
+  pythonRelaxDeps = [
+    "semver"
+  ];
+
+  dependencies = with python3.pkgs; [
+    setuptools
+    frida-python
+    prompt-toolkit
+    click
+    tabulate
+    semver
+    delegator-py
+    requests
+    flask
+    pygments
+  ];
+
+  propagatedBuildInputs = [
+    frida-tools
+    litecli
+  ];
+
+  makeWrapperArgs = [
+    "--prefix PATH : ${androidComposition.androidsdk}/libexec/android-sdk/build-tools/${buildToolsVersion}"
+  ];
+
+  meta = {
+    description = "Runtime mobile exploration toolkit, powered by Frida";
+    homepage = "https://github.com/sensepost/objection";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ exploitoverload ];
+    mainProgram = "objection";
+  };
+}
