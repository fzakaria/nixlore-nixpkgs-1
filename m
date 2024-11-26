From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] above: init at 2.7
Date: Tue, 26 Nov 2024 09:47:07 +0000
Message-ID: <359228.patch.9071fbfd927b@nixpkgs.nixlore.dev>
In-Reply-To: <359228@nixpkgs.nixlore.dev>
References: <359228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359228/commits/9071fbfd927bf8fa3af07e58fc52ffa135fa18de
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Invisible network protocol sniffer

https://github.com/casterbyte/Above
---
 pkgs/by-name/ab/above/package.nix | 41 +++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ab/above/package.nix

diff --git a/pkgs/by-name/ab/above/package.nix b/pkgs/by-name/ab/above/package.nix
new file mode 100644
index 000000000000..3fe3dbe49237
--- /dev/null
+++ b/pkgs/by-name/ab/above/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "above";
+  version = "2.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "casterbyte";
+    repo = "Above";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-tOSAci9aIALNCL3nLui96EdvqjNxnnuj2/dMdWLY9yI=";
+  };
+
+  build-system = with python3.pkgs; [ setuptools ];
+
+  dependencies = with python3.pkgs; [
+    colorama
+    scapy
+  ];
+
+  postFixup = ''
+    mv $out/bin/above.py $out/bin/$pname
+  '';
+
+  # Project has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Invisible network protocol sniffer";
+    homepage = "https://github.com/casterbyte/Above";
+    changelog = "https://github.com/casterbyte/Above/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "above";
+  };
+}
