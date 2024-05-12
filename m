From: "Lampros Pitsillos" <hauahx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cppman: init at 0.5.7
Date: Sun, 12 May 2024 21:30:35 +0000
Message-ID: <311178.patch.b37cdd336596@nixpkgs.nixlore.dev>
In-Reply-To: <311178@nixpkgs.nixlore.dev>
References: <311178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311178/commits/b37cdd336596c71fab304735a85bbbe7d2ea7f49
X-GitHub-Login: LamprosPitsillos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/aitjcize/cppman
Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 pkgs/by-name/cp/cppman/package.nix | 44 ++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/cp/cppman/package.nix

diff --git a/pkgs/by-name/cp/cppman/package.nix b/pkgs/by-name/cp/cppman/package.nix
new file mode 100644
index 000000000000..d440852915c7
--- /dev/null
+++ b/pkgs/by-name/cp/cppman/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+  groff,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "cppman";
+  version = "0.5.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "aitjcize";
+    repo = "cppman";
+    rev = "refs/tags/${version}";
+    hash = "sha256-dqLYYYIqcAdhcn2iRXv7YmYrJAM4w8H57Lu0B2p54cM=";
+  };
+
+  nativeBuildInputs = [
+    python3Packages.setuptools
+    python3Packages.wheel
+  ];
+  propagatedBuildInputs = [
+    python3Packages.beautifulsoup4
+    python3Packages.html5lib
+    groff
+  ];
+
+  pythonImportsCheck = [ "cppman" ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "C++ 98/11/14 manual pages for Linux/MacOS";
+    homepage = "https://github.com/aitjcize/cppman";
+    changelog = "https://github.com/aitjcize/cppman/blob/${src.rev}/ChangeLog";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ lampros ];
+    mainProgram = "cppman";
+  };
+}
