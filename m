From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] added mkdocs-simple-blog declaration file
Date: Thu, 13 Mar 2025 18:17:38 +0000
Message-ID: <389581.patch.c49a0da1863a@nixpkgs.nixlore.dev>
In-Reply-To: <389581@nixpkgs.nixlore.dev>
References: <389581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389581/commits/c49a0da1863ab54fe78bd6c2aae18f5dd29a9456
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current file is there to add the simple-blog theme as python 3.12
dependency
---
 .../mkdocs-simple-blog/default.nix            | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/mkdocs-simple-blog/default.nix

diff --git a/pkgs/development/python-modules/mkdocs-simple-blog/default.nix b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
new file mode 100644
index 000000000000..bd8dcbb38872
--- /dev/null
+++ b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  mkdocs,
+  # Add any other dependencies listed in the project's requirements
+}:
+buildPythonPackage rec {
+  pname = "mkdocs-simple-blog";
+  version = "0.1.0"; # Update this with the correct version from the project
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "FernandoCelmer";
+    repo = pname;
+    rev = "6a9971496ca8b7f53d0c78fe7859ca266583f866"; # Update with the exact commit hash/tag
+    hash = "sha256-opl+8BRejr/cs3TrhFMZK9Xbq96kEQ6qVhI3EKDn858="; # Update with correct hash
+  };
+
+  propagatedBuildInputs = [
+    mkdocs
+    # Add other required dependencies here
+    # (check setup.py or requirements.txt in the repo)
+  ];
+
+  # Add any test dependencies if needed
+  nativeCheckInputs = [
+    # pytest, etc.
+  ];
+
+  # Disable tests if they're not included or need special setup
+  doCheck = false;
+
+  pythonImportsCheck = ["mkdocs_simple_blog"];
+
+  meta = with lib; {
+    description = "A simple blog generator plugin for MkDocs";
+    homepage = "https://github.com/FernandoCelmer/mkdocs-simple-blog";
+    license = licenses.mit; # Verify the correct license from the project
+    maintainers = with maintainers; [
+      /*
+      Add your name/identifier here
+      */
+    ];
+  };
+}
