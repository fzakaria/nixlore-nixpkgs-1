From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imapdedup: init ad 1.1
Date: Mon, 11 Nov 2024 10:03:19 +0000
Message-ID: <355169.patch.1336f466bf24@nixpkgs.nixlore.dev>
In-Reply-To: <355169@nixpkgs.nixlore.dev>
References: <355169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355169/commits/1336f466bf24c755fa3d95652088d4d7e5dce812
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imapdedup/package.nix | 31 +++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/im/imapdedup/package.nix

diff --git a/pkgs/by-name/im/imapdedup/package.nix b/pkgs/by-name/im/imapdedup/package.nix
new file mode 100644
index 000000000000..03dc0fdc78d4
--- /dev/null
+++ b/pkgs/by-name/im/imapdedup/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "imapdedup";
+  version = "1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "quentinsf";
+    repo = "IMAPdedup";
+    rev = "refs/tags/${version}";
+    hash = "sha256-s49nnMjX1beZKTrlcjzp0nESIVRb/LZDycpnzz8fG+o=";
+  };
+
+  build-system = with python3Packages; [ hatchling ];
+
+  doCheck = false; # no tests
+
+  pythonImportsCheck = [ "imapdedup" ];
+
+  meta = {
+    description = "Duplicate email message remover";
+    homepage = "https://github.com/quentinsf/IMAPdedup";
+    maintainers = with lib.maintainers; [ sigmanificient ];
+    license = with lib.licenses; [ gpl2Only ];
+    mainProgram = "imapdedup";
+  };
+}
