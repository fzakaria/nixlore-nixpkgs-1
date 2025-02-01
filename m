From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exposor: init at 1.0.0
Date: Sat, 01 Feb 2025 21:10:54 +0000
Message-ID: <378647.patch.88178d42b076@nixpkgs.nixlore.dev>
In-Reply-To: <378647@nixpkgs.nixlore.dev>
References: <378647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378647/commits/88178d42b07606d429c8b6ecb8cac91bd07b25f2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool using internet search engines to detect exposed technologies with a unified syntax

https://github.com/abuyv/exposor
---
 pkgs/by-name/ex/exposor/package.nix | 45 +++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/ex/exposor/package.nix

diff --git a/pkgs/by-name/ex/exposor/package.nix b/pkgs/by-name/ex/exposor/package.nix
new file mode 100644
index 000000000000..bfb81bb2ef9b
--- /dev/null
+++ b/pkgs/by-name/ex/exposor/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "exposor";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "abuyv";
+    repo = "exposor";
+    tag = "v${version}";
+    hash = "sha256-D/AMoLMUUjiKbrDS90GkVLHncMHSmtfjLINf97LEU1w=";
+  };
+
+  postPatch = ''
+    # File contains unknown property
+    rm pyproject.toml
+  '';
+
+  build-system = with python3.pkgs; [ setuptools ];
+
+  dependencies = with python3.pkgs; [
+    python-dotenv
+    pyyaml
+    requests
+  ];
+
+  # Project has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "exposor" ];
+
+  meta = {
+    description = "Tool using internet search engines to detect exposed technologies with a unified syntax";
+    homepage = "https://github.com/abuyv/exposor";
+    changelog = "https://github.com/abuyv/exposor/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "exposor";
+  };
+}
