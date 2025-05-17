From: "jb" <jeanb.rocher@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.mistralai: init at 1.7.0
Date: Sat, 17 May 2025 13:23:23 +0000
Message-ID: <407954.patch.63f506dbfbfc@nixpkgs.nixlore.dev>
In-Reply-To: <407954@nixpkgs.nixlore.dev>
References: <407954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407954/commits/63f506dbfbfce07f1eced2b3279f3408c6f7120e
X-GitHub-Login: jbrocher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mistralai/default.nix      | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/mistralai/default.nix

diff --git a/pkgs/development/python-modules/mistralai/default.nix b/pkgs/development/python-modules/mistralai/default.nix
new file mode 100644
index 000000000000..57fef941b12d
--- /dev/null
+++ b/pkgs/development/python-modules/mistralai/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  poetry-core,
+  eval-type-backport,
+  httpx,
+  pydantic,
+  python-dateutil,
+  typing-inspection,
+}:
+buildPythonPackage rec {
+  pname = "mistralai";
+  version = "1.7.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mistralai";
+    repo = "client-python";
+    tag = "v${version}";
+    hash = "sha256-GYA0gtLIdYrGoUaPQvKYaI/CkDGZfW9aYZa2pAd0R7Y=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    eval-type-backport
+    httpx
+    pydantic
+    python-dateutil
+    typing-inspection
+  ];
+
+  pythonImportsCheck = [
+    "mistralai"
+  ];
+
+  # pyproject.toml assumes README-PYPI.md is present
+  preBuild = ''
+    cp README.md README-PYPI.md
+  '';
+
+  meta = {
+    description = "MistralAi Python SDK";
+    homepage = "https://github.com/mistralai/client-python";
+    changelog = "https://github.com/mistralai/client-python/releases/tag/${src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jbr ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1df25bc30548..e91e70482dc6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8867,6 +8867,8 @@ self: super: with self; {
 
   mistral-common = callPackage ../development/python-modules/mistral-common { };
 
+  mistralai = callPackage ../development/python-modules/mistralai { };
+
   mistune = callPackage ../development/python-modules/mistune { };
 
   mitmproxy = callPackage ../development/python-modules/mitmproxy { };
