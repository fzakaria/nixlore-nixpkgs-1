From: "xeals" <dev@xeal.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gersemi: init at 0.15.1
Date: Thu, 15 Aug 2024 01:51:09 +0000
Message-ID: <334747.patch.c7b97f1538b2@nixpkgs.nixlore.dev>
In-Reply-To: <334747@nixpkgs.nixlore.dev>
References: <334747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334747/commits/c7b97f1538b2b5c6f88371a516fba7ab594faec7
X-GitHub-Login: xeals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gersemi/package.nix | 32 +++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ge/gersemi/package.nix

diff --git a/pkgs/by-name/ge/gersemi/package.nix b/pkgs/by-name/ge/gersemi/package.nix
new file mode 100644
index 000000000000..969f8caa4117
--- /dev/null
+++ b/pkgs/by-name/ge/gersemi/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "gersemi";
+  version = "0.15.1";
+
+  src = fetchFromGitHub {
+    owner = "BlankSpruce";
+    repo = "gersemi";
+    rev = version;
+    hash = "sha256-MyiGmMITD6TlZ98qsSDalQWOWnpqelTrXKn6MmBGYS0=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    appdirs
+    colorama
+    lark
+    pyyaml
+  ];
+
+  meta = {
+    description = "Formatter to make your CMake code the real treasure";
+    homepage = "https://github.com/BlankSpruce/gersemi";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ xeals ];
+    mainProgram = "gersemi";
+  };
+}
