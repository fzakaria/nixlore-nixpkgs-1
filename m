From: "linuxissuper" <m+nix@linuxistcool.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meteo-qt: init at 3.4
Date: Sat, 21 Sep 2024 13:34:33 +0000
Message-ID: <343502.patch.377462189133@nixpkgs.nixlore.dev>
In-Reply-To: <343502@nixpkgs.nixlore.dev>
References: <343502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343502/commits/377462189133351261c27d68439759a4584485ba
X-GitHub-Login: linuxissuper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meteo-qt/package.nix | 45 ++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/me/meteo-qt/package.nix

diff --git a/pkgs/by-name/me/meteo-qt/package.nix b/pkgs/by-name/me/meteo-qt/package.nix
new file mode 100644
index 000000000000..33df8b4095b5
--- /dev/null
+++ b/pkgs/by-name/me/meteo-qt/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  qt5,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "meteo-qt";
+  version = "3.4";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "dglent";
+    repo = "meteo-qt";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-J9R6UGfj3vaPfn0vmjeRMsHryc/1pxoKyIE9wteVYbY=";
+  };
+
+  nativeBuildInputs = [
+    qt5.qttools
+    qt5.wrapQtAppsHook
+  ];
+
+  build-system = with python3Packages; [ sip ];
+
+  dependencies = with python3Packages; [
+    lxml
+    pyqt5
+  ];
+
+  pythonImportsCheck = [ "meteo_qt" ];
+
+  makeWrapperArgs = [ "\${qtWrapperArgs[@]}" ];
+
+  meta = {
+    description = "System tray application for weather status information";
+    homepage = "https://github.com/dglent/meteo-qt";
+    changelog = "https://github.com/dglent/meteo-qt/blob/${src.rev}/CHANGELOG";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ linuxissuper ];
+    mainProgram = "meteo-qt";
+    platforms = lib.platforms.linux;
+  };
+}
