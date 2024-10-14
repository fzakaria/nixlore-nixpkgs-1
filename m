From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitxray: init at -1.0.15-unstable-2024-09-20
Date: Mon, 14 Oct 2024 16:14:33 +0000
Message-ID: <348563.patch.e1ac8ed8b45a@nixpkgs.nixlore.dev>
In-Reply-To: <348563@nixpkgs.nixlore.dev>
References: <348563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348563/commits/e1ac8ed8b45aecacb830b409299f3f448d9fd45d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool which leverages Public GitHub REST APIs for various tasks

https://github.com/kulkansecurity/gitxray
---
 pkgs/by-name/gi/gitxray/package.nix | 34 +++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/gi/gitxray/package.nix

diff --git a/pkgs/by-name/gi/gitxray/package.nix b/pkgs/by-name/gi/gitxray/package.nix
new file mode 100644
index 000000000000..f72da4c0857c
--- /dev/null
+++ b/pkgs/by-name/gi/gitxray/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "gitxray";
+  version = "1.0.15-unstable-2024-09-20";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "kulkansecurity";
+    repo = "gitxray";
+    # https://github.com/kulkansecurity/gitxray/issues/1
+    rev = "7e02f8c789f1c8bf3f4df6c1c301d1a666cedd1c";
+    hash = "sha256-ucXHfclvaAbSi2HtrhkR2iW0r7jWq9yHqROwRAowOhA=";
+  };
+
+  build-system = with python3.pkgs; [ setuptools ];
+
+  dependencies = with python3.pkgs; [ requests ];
+
+  pythonImportsCheck = [ "gitxray" ];
+
+  meta = {
+    description = "Tool which leverages Public GitHub REST APIs for various tasks";
+    homepage = "https://github.com/kulkansecurity/gitxray";
+    changelog = "https://github.com/kulkansecurity/gitxray/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "gitxray";
+  };
+}
