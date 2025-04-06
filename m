From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python313Packages.donut-shellcode: init at 1.1
Date: Sun, 06 Apr 2025 08:43:49 +0000
Message-ID: <396514.patch.a199a73bda4c@nixpkgs.nixlore.dev>
In-Reply-To: <396514@nixpkgs.nixlore.dev>
References: <396514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396514/commits/a199a73bda4c03c681e31f23004d5030966dfa8e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module to generate x86, x64, or AMD64+x86 position-independent shellcode

https://github.com/TheWover/donut
---
 .../donut-shellcode/default.nix               | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/donut-shellcode/default.nix

diff --git a/pkgs/development/python-modules/donut-shellcode/default.nix b/pkgs/development/python-modules/donut-shellcode/default.nix
new file mode 100644
index 000000000000..42be76fc8c3f
--- /dev/null
+++ b/pkgs/development/python-modules/donut-shellcode/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "donut-shellcode";
+  version = "1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "TheWover";
+    repo = "donut";
+    rev = "v${version}";
+    hash = "sha256-gKa7ngq2+r4EYRdwH9AWnJodJjCdppzKch4Ve/4ZPhk=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "donut" ];
+
+  meta = {
+    description = "Module to generate x86, x64, or AMD64+x86 position-independent shellcode";
+    homepage = "https://github.com/TheWover/donut";
+    changelog = "https://github.com/TheWover/donut/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
