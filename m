From: "Summer Tea" <zestypurple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fenrir: init at 2025.06.07
Date: Tue, 17 Jun 2025 05:56:33 +0000
Message-ID: <417443.patch.b59196dddf35@nixpkgs.nixlore.dev>
In-Reply-To: <417443@nixpkgs.nixlore.dev>
References: <417443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417443/commits/b59196dddf355ded39601bdca76333c4fce225d0
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fenrir/package.nix | 49 ++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/fe/fenrir/package.nix

diff --git a/pkgs/by-name/fe/fenrir/package.nix b/pkgs/by-name/fe/fenrir/package.nix
new file mode 100644
index 000000000000..e7912fdb8b2d
--- /dev/null
+++ b/pkgs/by-name/fe/fenrir/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitea,
+  versionCheckHook,
+  gitUpdater,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "fenrir";
+  version = "2025.06.07";
+
+  src = fetchFromGitea {
+    domain = "git.stormux.org";
+    owner = "storm";
+    repo = "fenrir";
+    tag = version;
+    hash = "sha256-6cPkeMnz86zYEIKcCxQtXUthjf3PJRZ+yAL6FQhxeHg=";
+  };
+
+  dependencies = with python3Packages; [
+    daemonize
+    evdev
+    pexpect
+    pyenchant
+    pyperclip
+    pyte
+    pyudev
+    pyxdg
+    setproctitle
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = gitUpdater { };
+  };
+
+  meta = {
+    description = "Modern, modular, flexible and fast console screen reader";
+    homepage = "https://git.stormux.org/storm/fenrir";
+    license = lib.licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [
+      acuteaangle
+    ];
+    mainProgram = "fenrir";
+  };
+}
