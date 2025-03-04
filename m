From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ninjavis: init at 0.2.1
Date: Tue, 04 Mar 2025 09:32:55 +0000
Message-ID: <386963.patch.b3229208ee54@nixpkgs.nixlore.dev>
In-Reply-To: <386963@nixpkgs.nixlore.dev>
References: <386963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386963/commits/b3229208ee54833f2417cc9f675c23bb16baba53
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/chagui/ninjavis/tree/main
---
 pkgs/by-name/ni/ninjavis/package.nix | 44 ++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ni/ninjavis/package.nix

diff --git a/pkgs/by-name/ni/ninjavis/package.nix b/pkgs/by-name/ni/ninjavis/package.nix
new file mode 100644
index 000000000000..9d24ea24eaca
--- /dev/null
+++ b/pkgs/by-name/ni/ninjavis/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "ninjavis";
+  version = "0.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "chagui";
+    repo = "ninjavis";
+    tag = "v${version}";
+    hash = "sha256-4MXU43noG0mKwiXWrLu1tW9YGkU1YjP/UoUKZzVer14=";
+  };
+
+  build-system = [
+    python3Packages.poetry-core
+  ];
+
+  pythonImportsCheck = [
+    "ninjavis"
+  ];
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    env --ignore-environment $out/bin/ninjavis --help
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Generate visualization from Ninja build logs";
+    homepage = "https://github.com/chagui/ninjavis";
+    changelog = "https://github.com/chagui/ninjavis/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pbsds ];
+    mainProgram = "ninjavis";
+  };
+}
