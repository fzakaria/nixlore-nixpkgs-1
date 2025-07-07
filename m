From: "Nicholas Sielicki" <nix@opensource.nslick.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lswmi: init at v1.2.0
Date: Mon, 07 Jul 2025 03:24:35 +0000
Message-ID: <423087.patch.72f850276118@nixpkgs.nixlore.dev>
In-Reply-To: <423087@nixpkgs.nixlore.dev>
References: <423087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423087/commits/72f850276118fa0ca526897218fcbc1a50c537bd
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Nicholas Sielicki <nix@opensource.nslick.com>
Signed-off-by: Nicholas Sielicki <opensource@nslick.com>
---
 pkgs/by-name/ls/lswmi/package.nix | 33 +++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ls/lswmi/package.nix

diff --git a/pkgs/by-name/ls/lswmi/package.nix b/pkgs/by-name/ls/lswmi/package.nix
new file mode 100644
index 000000000000..c8937124945e
--- /dev/null
+++ b/pkgs/by-name/ls/lswmi/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "lswmi";
+  version = "1.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Wer-Wolf";
+    repo = "lswmi";
+    tag = "v${version}";
+    hash = "sha256-zggtVh34SoNjSfNqMDrnyjiU0sUT6+6cdmfPaSbf7YQ=";
+  };
+
+  build-system = [ python3Packages.hatchling ];
+
+  pythonImportsCheck = [
+    "lswmi"
+  ];
+
+  meta = {
+    description = "Utility to retrieve information about WMI devices on Linux";
+    homepage = "https://github.com/Wer-Wolf/lswmi";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ sielicki ];
+    mainProgram = "lswmi";
+    platforms = lib.platforms.linux;
+  };
+}
