From: "MayNiklas" <info@niklas-steffen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] turbocase: init 1.8.0
Date: Tue, 08 Oct 2024 09:02:08 +0000
Message-ID: <347257.patch.94108610fd8a@nixpkgs.nixlore.dev>
In-Reply-To: <347257@nixpkgs.nixlore.dev>
References: <347257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347257/commits/94108610fd8acf4e3847aace378a593a913743db
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turbocase/package.nix | 33 +++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/tu/turbocase/package.nix

diff --git a/pkgs/by-name/tu/turbocase/package.nix b/pkgs/by-name/tu/turbocase/package.nix
new file mode 100644
index 000000000000..cfc46e3c5a27
--- /dev/null
+++ b/pkgs/by-name/tu/turbocase/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  python3,
+  fetchFromGitea,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "turbocase";
+  version = "1.8.0";
+  pyproject = true;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "MartijnBraam";
+    repo = "TurboCase";
+    rev = version;
+    hash = "sha256-mwWN7XYKr/BD9r935oElqoQN87kdrrWjkmhURkAkjj4=";
+  };
+
+  build-system = [ python3.pkgs.setuptools ];
+
+  dependencies = [ python3.pkgs.sexpdata ];
+
+  pythonImportsCheck = [ "turbocase" ];
+
+  meta = {
+    description = "Generate an OpenSCAD case template from a KiCAD PCB";
+    homepage = "https://turbocase.org";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ MayNiklas ];
+    mainProgram = "turbocase";
+  };
+}
