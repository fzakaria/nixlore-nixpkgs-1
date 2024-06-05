From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cute-sway-recorder: init at 0-unstable-2024-05-05
Date: Wed, 05 Jun 2024 09:39:30 +0000
Message-ID: <317398.patch.86de9bf7122e@nixpkgs.nixlore.dev>
In-Reply-To: <317398@nixpkgs.nixlore.dev>
References: <317398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317398/commits/86de9bf7122e4d44642c3dd4293632f1787dbe78
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/cu/cute-sway-recorder/package.nix | 57 +++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/cu/cute-sway-recorder/package.nix

diff --git a/pkgs/by-name/cu/cute-sway-recorder/package.nix b/pkgs/by-name/cu/cute-sway-recorder/package.nix
new file mode 100644
index 000000000000..75966019eefe
--- /dev/null
+++ b/pkgs/by-name/cu/cute-sway-recorder/package.nix
@@ -0,0 +1,57 @@
+{ lib
+, python3
+, fetchFromGitHub
+, poetry
+, poetryPlugins
+, wf-recorder
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "cute-sway-recorder";
+  version = "0-unstable-2024-05-05";
+
+  src = fetchFromGitHub {
+    owner = "it-is-wednesday";
+    repo = "cute-sway-recorder";
+    rev = "024ca32da63f4543cf3195ed8023749079f9aeb0";
+    hash = "sha256-3VSpVehcCQsId3J4Sp3jNXZuTocHFCUVXCBXdDcvfvM=";
+  };
+
+  pyproject = true;
+
+  nativeBuildInputs = [
+    python3.pkgs.poetry-core
+    poetry
+    poetryPlugins.poetry-plugin-export
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    cachecontrol
+    cleo
+    dulwich
+    fastjsonschema
+    filelock
+    keyring
+    pexpect
+    pkginfo
+    platformdirs
+    pyside6
+    requests-toolbelt
+    shellingham
+    tomlkit
+    trove-classifiers
+    virtualenv
+    wf-recorder
+  ];
+
+  pythonImportsCheck = [ "cute_sway_recorder" ];
+
+  meta = with lib; {
+    description = "SwayWM screen recorder; a GUI for wf-recorder";
+    homepage = "https://github.com/it-is-wednesday/cute-sway-recorder";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ fgaz ];
+    mainProgram = "cute-sway-recorder";
+    platforms = platforms.linux;
+  };
+}
