From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nipap-www: init at 0.32.7
Date: Sun, 15 Jun 2025 22:30:06 +0000
Message-ID: <417076.patch.9c9c3642f0c9@nixpkgs.nixlore.dev>
In-Reply-To: <417076@nixpkgs.nixlore.dev>
References: <417076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417076/commits/9c9c3642f0c96aa81319e620b7233d84ba9da746
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nipap-www/package.nix | 51 +++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ni/nipap-www/package.nix

diff --git a/pkgs/by-name/ni/nipap-www/package.nix b/pkgs/by-name/ni/nipap-www/package.nix
new file mode 100644
index 000000000000..33355ce94a28
--- /dev/null
+++ b/pkgs/by-name/ni/nipap-www/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "nipap-www";
+  inherit (python3Packages.nipap) version src;
+  pyproject = true;
+
+  sourceRoot = "${src.name}/nipap-www";
+
+  postPatch = ''
+    # Load Flask config additionally from FLASK_ environment variables.
+    # This makes providing secrets easier.
+    sed -i nipapwww/__init__.py \
+      -e '/^\s*app =/a\    app.config.from_prefixed_env()'
+  '';
+
+  pythonRelaxDeps = true; # deps are tightly specified
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    flask
+    nipap
+    pynipap
+  ];
+
+  passthru = {
+    inherit (python3Packages) gunicorn python;
+    pythonPath = python3Packages.makePythonPath dependencies;
+  };
+
+  meta = {
+    description = "Neat IP Address Planner CLI, web UI";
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
+  };
+}
