From: "Adrien Langou" <adrien.langou@epita.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mu-editor: init at 1.1.0-alpha.2
Date: Fri, 29 Dec 2023 00:54:13 +0000
Message-ID: <277443.patch.b44a03e75499@nixpkgs.nixlore.dev>
In-Reply-To: <277443@nixpkgs.nixlore.dev>
References: <277443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277443/commits/b44a03e75499e1c5a2ada9b07e5e2a8218b0d7cb
X-GitHub-Login: Rookeur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/mu/default.nix | 59 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/applications/editors/mu/default.nix

diff --git a/pkgs/applications/editors/mu/default.nix b/pkgs/applications/editors/mu/default.nix
new file mode 100644
index 000000000000..caff85e8bffa
--- /dev/null
+++ b/pkgs/applications/editors/mu/default.nix
@@ -0,0 +1,59 @@
+{ lib
+, python3
+, fetchFromGitHub
+, qt5
+}:
+
+let
+  py = python3.override {
+    packageOverrides = self: super: {
+      pyqt5 = super.pyqt5.override { withSerialPort = true; };
+    };
+  };
+in
+py.pkgs.buildPythonApplication rec {
+  pname = "mu-editor";
+  version = "1.1.0-alpha.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mu-editor";
+    repo = "mu";
+    rev = version;
+    sha256 = "sha256-I38Jy1ArMUKtxCNnAFndA6fpUi0TJP+QJNlU1YzfYL8=";
+  };
+
+  nativeBuildInputs = [
+    py.pkgs.setuptools
+    py.pkgs.wheel
+    qt5.wrapQtAppsHook
+  ];
+
+  makeWrapperArgs = [ "\${qtWrapperArgs[@]}" ];
+
+  propagatedBuildInputs = with py.pkgs; [
+    pyqt5
+    qscintilla
+    pyqtchart
+    pycodestyle
+    pyflakes
+    pyserial
+    qtconsole
+    pgzero
+    appdirs
+    semver
+    nudatus
+    black
+    flask
+  ];
+
+  pythonImportsCheck = [ "mu" ];
+
+  meta = with lib; {
+    description = "A simple Python editor for beginner programmers";
+    homepage = "https://github.com/mu-editor/mu";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ rookeur ];
+    mainProgram = "mu-editor";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 85a35a22b721..5f36dae40f63 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10154,6 +10154,8 @@ with pkgs;
 
   mtail = callPackage ../servers/monitoring/mtail { };
 
+  mu-editor = libsForQt5.callPackage ../applications/editors/mu { };
+
   mujmap = callPackage ../applications/networking/mujmap {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
