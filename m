From: "Benedikt Rips" <benedikt.rips@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bt-dualboot: init at 1.0.1
Date: Mon, 05 May 2025 20:03:31 +0000
Message-ID: <404468.patch.fc75eedbc977@nixpkgs.nixlore.dev>
In-Reply-To: <404468@nixpkgs.nixlore.dev>
References: <404468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404468/commits/fc75eedbc977d8d5dd503b383798d2a15ce4a75f
X-GitHub-Login: bmrips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bt/bt-dualboot/package.nix | 44 +++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/bt/bt-dualboot/package.nix

diff --git a/pkgs/by-name/bt/bt-dualboot/package.nix b/pkgs/by-name/bt/bt-dualboot/package.nix
new file mode 100644
index 000000000000..1d5cc7a1b292
--- /dev/null
+++ b/pkgs/by-name/bt/bt-dualboot/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  chntpw,
+  versionCheckHook,
+  nix-update-script,
+  runCommand,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "bt-dualboot";
+  version = "1.0.1";
+  format = "pyproject";
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "x2es";
+    repo = "bt-dualboot";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/V94RMBseJ1fMe6YaCImHKYmwPzFNE+C5+xoiMj2Vl4=";
+  };
+
+  build-system = [ python3Packages.poetry-core ];
+  dependencies = [ chntpw ];
+  nativeBuildInputs = [ versionCheckHook ];
+
+  pythonImportsCheck = [ "bt_dualboot" ];
+  passthru.tests.help = runCommand "help" { } ''
+    ${lib.getExe finalAttrs} --help >/dev/null
+    touch $out
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Sync Bluetooth for dualboot Linux and Windows";
+    homepage = "https://github.com/x2es/bt-dualboot";
+    license = lib.licenses.mit;
+    mainProgram = "bt-dualboot";
+    maintainers = [ lib.maintainers.bmrips ];
+    platforms = lib.platforms.linux;
+  };
+})
