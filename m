From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nipap-cli: init at 0.32.7
Date: Sun, 15 Jun 2025 22:30:05 +0000
Message-ID: <417076.patch.4abad970d7d2@nixpkgs.nixlore.dev>
In-Reply-To: <417076@nixpkgs.nixlore.dev>
References: <417076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417076/commits/4abad970d7d207d04dddc8e648503e082ca22c6b
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nipap-cli/package.nix | 53 +++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/ni/nipap-cli/package.nix

diff --git a/pkgs/by-name/ni/nipap-cli/package.nix b/pkgs/by-name/ni/nipap-cli/package.nix
new file mode 100644
index 000000000000..4568bfe13755
--- /dev/null
+++ b/pkgs/by-name/ni/nipap-cli/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  python312Packages,
+}:
+
+let
+  python3Packages = python312Packages;
+in
+python3Packages.buildPythonApplication rec {
+  pname = "nipap-cli";
+  inherit (python3Packages.nipap) version src;
+  pyproject = true;
+
+  sourceRoot = "${src.name}/nipap-cli";
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'docutils==0.20.1' 'docutils'
+  '';
+
+  build-system = with python3Packages; [
+    setuptools
+    docutils
+  ];
+
+  dependencies = with python3Packages; [
+    ipy
+    pynipap
+  ];
+
+  checkInputs = with python3Packages; [
+    pythonImportsCheckHook
+  ];
+  pythonImportsCheck = [
+    "nipap_cli.nipap_cli"
+  ];
+
+  meta = {
+    description = "Neat IP Address Planner CLI";
+    longDescription = ''
+      NIPAP is the best open source IPAM in the known universe,
+      challenging classical IP address management (IPAM) systems in many areas.
+    '';
+    homepage = "https://github.com/SpriteLink/NIPAP";
+    changelog = "https://github.com/SpriteLink/NIPAP/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      lukegb
+    ];
+    platforms = lib.platforms.all;
+    mainProgram = "nipap";
+  };
+}
