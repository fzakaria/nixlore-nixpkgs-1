From: =?utf-8?q?Th=C3=A9o_Bori?= <theo1.bori@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hererocks: init at 0.25.1
Date: Wed, 11 Dec 2024 18:36:30 +0000
Message-ID: <364309.patch.efcb22d903a7@nixpkgs.nixlore.dev>
In-Reply-To: <364309@nixpkgs.nixlore.dev>
References: <364309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364309/commits/efcb22d903a70fa83e56e01c5bb3a18692c62a09
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hererocks/package.nix | 49 +++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/he/hererocks/package.nix

diff --git a/pkgs/by-name/he/hererocks/package.nix b/pkgs/by-name/he/hererocks/package.nix
new file mode 100644
index 000000000000..25e263259834
--- /dev/null
+++ b/pkgs/by-name/he/hererocks/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  nix-update-script,
+  fetchFromGitHub,
+  python3Packages,
+  gcc,
+  git,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "hererocks";
+  version = "0.25.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "luarocks";
+    repo = "hererocks";
+    tag = "${version}";
+    hash = "sha256-y28MTFncy5oD57jpY6AN+X/58OzY3ae3rSL236rfuL0=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  # No tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "hererocks" ];
+
+  makeWrapperArgs = [
+    "--prefix PATH : ${
+      lib.makeBinPath [
+        gcc
+        git
+      ]
+    }"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool for installing Lua and LuaRocks locally";
+    homepage = "https://github.com/luarocks/hererocks";
+    changelog = "https://github.com/luarocks/hererocks/blob/${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ theobori ];
+    mainProgram = "hererocks";
+  };
+}
