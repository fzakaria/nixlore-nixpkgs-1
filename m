From: "Steffen Beyer" <steffen@beyer.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pushlog: init at 0.3.1
Date: Sat, 31 May 2025 14:22:15 +0000
Message-ID: <412677.patch.919582465b96@nixpkgs.nixlore.dev>
In-Reply-To: <412677@nixpkgs.nixlore.dev>
References: <412677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412677/commits/919582465b9666a035fc7956b948f2dc02c50f19
X-GitHub-Login: serpent213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A lightweight Python daemon that filters and forwards journald log messages
to Pushover
---
 pkgs/by-name/pu/pushlog/package.nix | 42 +++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/pu/pushlog/package.nix

diff --git a/pkgs/by-name/pu/pushlog/package.nix b/pkgs/by-name/pu/pushlog/package.nix
new file mode 100644
index 000000000000..8c5639daf0e0
--- /dev/null
+++ b/pkgs/by-name/pu/pushlog/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "pushlog";
+  version = "0.3.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "serpent213";
+    repo = "pushlog";
+    tag = "v${version}";
+    sha256 = "sha256-xlzEBSV6AKj24E/RZKksBnYQtNAaHZaff9p0K6Lxvco=";
+  };
+
+  nativeBuildInputs = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    click
+    fuzzywuzzy
+    levenshtein
+    pyyaml
+    systemd
+  ];
+
+  checkInputs = with python3Packages; [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Lightweight Python daemon that filters and forwards systemd journal to Pushover";
+    homepage = "https://github.com/serpent213/pushlog";
+    platforms = lib.platforms.linux;
+    mainProgram = "pushlog";
+    license = lib.licenses.bsd0;
+    maintainers = with lib.maintainers; [ serpent213 ];
+  };
+}
