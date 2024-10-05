From: "ElliottSullingeFarrall" <elliott.chalford@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jtbl: init at 1.6.0
Date: Sat, 05 Oct 2024 16:31:29 +0000
Message-ID: <346699.patch.00abb2f9316e@nixpkgs.nixlore.dev>
In-Reply-To: <346699@nixpkgs.nixlore.dev>
References: <346699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346699/commits/00abb2f9316ec90763098fac47c7ba45393e5381
X-GitHub-Login: elliott-farrall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jt/jtbl/package.nix | 39 ++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/jt/jtbl/package.nix

diff --git a/pkgs/by-name/jt/jtbl/package.nix b/pkgs/by-name/jt/jtbl/package.nix
new file mode 100644
index 000000000000..ff5d4e1d4ad8
--- /dev/null
+++ b/pkgs/by-name/jt/jtbl/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "jtbl";
+  version = "1.6.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "kellyjonbrazil";
+    repo = "jtbl";
+    rev = "v${version}";
+    hash = "sha256-ILQwUpjNueaYR5hxOWd5kZSPhVoFnnS2FcttyKSTPr8=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    wheel
+  ];
+
+  dependencies = with python3Packages; [
+    tabulate
+  ];
+
+  pythonImportsCheck = [ "jtbl" ];
+
+  meta = {
+    description = "CLI tool to convert JSON and JSON Lines to terminal, CSV, HTTP, and markdown tables";
+    homepage = "https://kellyjonbrazil.github.io/jtbl";
+    downloadPage = "https://github.com/kellyjonbrazil/jtbl/releases/tag/${src.rev}";
+    changelog = "https://github.com/kellyjonbrazil/jtbl/blob/${src.rev}/CHANGELOG";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ElliottSullingeFarrall ];
+    mainProgram = "jtbl";
+  };
+}
