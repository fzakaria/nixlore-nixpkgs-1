From: "Samuel Tardieu" <sam@rfc1149.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sphinxygen: init at 1.0.4
Date: Fri, 25 Oct 2024 16:24:07 +0000
Message-ID: <351219.patch.4217d1a76f21@nixpkgs.nixlore.dev>
In-Reply-To: <351219@nixpkgs.nixlore.dev>
References: <351219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351219/commits/4217d1a76f21f8466c78efa41eba836a0ca49045
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/sphinxygen/package.nix | 33 ++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/sp/sphinxygen/package.nix

diff --git a/pkgs/by-name/sp/sphinxygen/package.nix b/pkgs/by-name/sp/sphinxygen/package.nix
new file mode 100644
index 000000000000..4ef1ad7d628b
--- /dev/null
+++ b/pkgs/by-name/sp/sphinxygen/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  python3,
+  fetchFromGitLab,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "sphinxygen";
+  version = "1.0.4";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    owner = "drobilla";
+    repo = "sphinxygen";
+    rev = "v${version}";
+    hash = "sha256-TIACg89E/BaMwPgFqj6JUncq7BI5xQ9jUDe4nQ9YiI4=";
+  };
+
+  build-system = with python3.pkgs; [
+    setuptools
+  ];
+
+  pythonImportsCheck = [ "sphinxygen" ];
+
+  meta = {
+    description = "Generates Sphinx markup from an XML description extracted by Doxygen";
+    homepage = "https://gitlab.com/drobilla/sphinxygen";
+    changelog = "https://gitlab.com/drobilla/sphinxygen/-/releases/v${version}";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ samueltardieu ];
+    mainProgram = "sphinxygen";
+  };
+}
