From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roboenum: init at 0-unstable-2025-06-04
Date: Thu, 10 Jul 2025 13:09:54 +0000
Message-ID: <424051.patch.3b68909ebc55@nixpkgs.nixlore.dev>
In-Reply-To: <424051@nixpkgs.nixlore.dev>
References: <424051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424051/commits/3b68909ebc55aab27b44eaeddccb5f577dbf7ea0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Robots.txt Web Recon and Enumeration Tool

https://github.com/QTShade/RoboEnum
---
 pkgs/by-name/ro/roboenum/package.nix | 41 ++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ro/roboenum/package.nix

diff --git a/pkgs/by-name/ro/roboenum/package.nix b/pkgs/by-name/ro/roboenum/package.nix
new file mode 100644
index 000000000000..48d22b8e8111
--- /dev/null
+++ b/pkgs/by-name/ro/roboenum/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "roboenum";
+  version = "0-unstable-2025-06-04";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "QTShade";
+    repo = "RoboEnum";
+    # https://github.com/QTShade/RoboEnum/issues/2
+    rev = "1401cfe41486c982cc38a2c2401689bd25963e1a";
+    hash = "sha256-T4KVsMKxqrblznZhAeR+OV5xX5nCX/7Umf/xRK++Fqw=";
+  };
+
+  sourceRoot = "${src.name}/${pname}";
+
+  build-system = with python3.pkgs; [ setuptools ];
+
+  dependencies = with python3.pkgs; [
+    colorama
+    httpx
+  ];
+
+  # Project has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "roboenum" ];
+
+  meta = {
+    description = "Robots.txt Web Recon and Enumeration Tool";
+    homepage = "https://github.com/QTShade/RoboEnum";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "roboenum";
+  };
+}
