From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] fluxviz: init at unstable-2024-11-08
Date: Tue, 04 Mar 2025 22:03:08 +0000
Message-ID: <387118.patch.6a214373fd4e@nixpkgs.nixlore.dev>
In-Reply-To: <387118@nixpkgs.nixlore.dev>
References: <387118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387118/commits/6a214373fd4eead61c44fcc7f017de4f34710d19
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluxviz/package.nix | 43 +++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/fl/fluxviz/package.nix

diff --git a/pkgs/by-name/fl/fluxviz/package.nix b/pkgs/by-name/fl/fluxviz/package.nix
new file mode 100644
index 000000000000..59e97a1975bd
--- /dev/null
+++ b/pkgs/by-name/fl/fluxviz/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "fluxvis";
+  version = "unstable-2024-11-08";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "adafruit";
+    repo = "fluxvis";
+    rev = "cc567b8611af0f1110efd19b853516b00663155e";
+    hash = "sha256-YySlyfN1JDNyBycATXLWxpqmNYPQH2aEQY6kJ3pjTTU=";
+  };
+
+  # Can't be handled by pythonRelaxDepsHook; clean up when #382125 lands
+  prePatch = ''
+    sed -i '/setuptools_scm\[toml\]/d' pyproject.toml
+  '';
+
+  build-system = with python3.pkgs; [
+    setuptools
+    wheel
+  ];
+
+  dependencies = with python3.pkgs; [
+    numpy
+    scikit-image
+  ];
+
+  pythonImportsCheck = [ "fluxvis" ];
+
+  meta = {
+    description = "A magnetic flux visualizer for Greazeweazle-compatible floppy images";
+    homepage = "https://github.com/adafruit/fluxvis/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nicoo ];
+    mainProgram = "fluxvis";
+  };
+}
