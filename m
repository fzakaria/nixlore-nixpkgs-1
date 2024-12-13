From: "NewDawn0" <newdawn.v0.0+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/20] Add vocab package
Date: Fri, 13 Dec 2024 17:37:34 +0000
Message-ID: <364975.patch.e5626b72d89d@nixpkgs.nixlore.dev>
In-Reply-To: <364975@nixpkgs.nixlore.dev>
References: <364975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975/commits/e5626b72d89ddb7c5df5c26b29e12a3cb2ea4bb1
X-GitHub-Login: NewDawn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A vocabulary learning tool
---
 pkgs/by-name/vo/vocab/package.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/vo/vocab/package.nix

diff --git a/pkgs/by-name/vo/vocab/package.nix b/pkgs/by-name/vo/vocab/package.nix
new file mode 100644
index 000000000000..cd51fb625146
--- /dev/null
+++ b/pkgs/by-name/vo/vocab/package.nix
@@ -0,0 +1,25 @@
+{
+  fetchFromGitHub,
+  lib,
+  python3Packages,
+  translate,
+}:
+python3Packages.buildPythonPackage {
+  name = "vocab";
+  version = "1.0.0";
+  propagagedBuildInputs = [translate];
+  buildInputs = with python3Packages; [setuptools];
+  src = fetchFromGitHub {
+    owner = "NewDawn0";
+    repo = "vocab";
+    rev = "e1c11d2570b5f9e8d1a18652391cb6ab7623c574";
+    hash = "sha256-3aPc+ivec8M+iD8ZDL+rWJrL+2jVhmcp2Bdc9jxpi3Y=";
+  };
+
+  meta = with lib; {
+    description = "Learn vocabulary efficiently using the CLI";
+    homepage = "https://github.com/NewDawn0/vocab";
+    maintainers = with maintainers; [NewDawn0];
+    license = licenses.mit;
+  };
+}
