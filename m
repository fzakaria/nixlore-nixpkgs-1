From: "NoRePercussions" <tucker@tuckershea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] salt-lint: init at 0.9.2
Date: Thu, 23 May 2024 03:11:03 +0000
Message-ID: <313854.patch.9b86424f3174@nixpkgs.nixlore.dev>
In-Reply-To: <313854@nixpkgs.nixlore.dev>
References: <313854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313854/commits/9b86424f3174ce8c7e5a04002c40ebdfecd620f4
X-GitHub-Login: NoRePercussions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/salt-lint/package.nix | 37 +++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/sa/salt-lint/package.nix

diff --git a/pkgs/by-name/sa/salt-lint/package.nix b/pkgs/by-name/sa/salt-lint/package.nix
new file mode 100644
index 000000000000..54411567e3f9
--- /dev/null
+++ b/pkgs/by-name/sa/salt-lint/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchPypi,
+  python3Packages,
+  testers,
+  salt-lint,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "salt-lint";
+  version = "0.9.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-f3Tmguf9eHIqbTkeqO3J/HlRE+z9QGV9aAV9QE7nvo4=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    pathspec
+    pyyaml
+  ];
+
+  pythonImportsCheck = [ "saltlint" ];
+
+  passthru.tests = {
+    version = testers.testVersion { package = salt-lint; };
+  };
+
+  meta = with lib; {
+    description = "Command-line utility that checks for best practices in SaltStack";
+    homepage = "https://salt-lint.readthedocs.io";
+    license = licenses.mit;
+    maintainers = with maintainers; [ norepercussions ];
+    mainProgram = "salt-lint";
+  };
+}
