From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lyto: init at 0.2.2
Date: Thu, 13 Mar 2025 14:37:53 +0000
Message-ID: <389520.patch.7fb1fdd4b483@nixpkgs.nixlore.dev>
In-Reply-To: <389520@nixpkgs.nixlore.dev>
References: <389520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389520/commits/7fb1fdd4b483ceedf41d5fe45df4b61c0fa64763
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Practically unmodified from nix-init
---
 pkgs/by-name/ly/lyto/package.nix | 42 ++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ly/lyto/package.nix

diff --git a/pkgs/by-name/ly/lyto/package.nix b/pkgs/by-name/ly/lyto/package.nix
new file mode 100644
index 000000000000..387032f53e4c
--- /dev/null
+++ b/pkgs/by-name/ly/lyto/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "lyto";
+  version = "0.2.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "eeriemyxi";
+    repo = "lyto";
+    tag = "v${version}";
+    hash = "sha256-XCAM7vo4EcbIxFddggeqABru4epE2jW2YpF++I0mpdU=";
+  };
+
+  build-system = [
+    python3.pkgs.hatchling
+  ];
+
+  dependencies = with python3.pkgs; [
+    qrcode
+    rich
+    sixel
+    zeroconf
+  ];
+
+  pythonImportsCheck = [
+    "lyto"
+  ];
+
+  meta = {
+    description = "Automatic wireless ADB connection using QR codes";
+    homepage = "https://github.com/eeriemyxi/lyto";
+    changelog = "https://github.com/eeriemyxi/lyto/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ atemu ];
+    mainProgram = "lyto";
+  };
+}
