From: =?utf-8?q?Th=C3=A9o_Bori?= <theo1.bori@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nodezator: init at 1.5.4
Date: Sun, 02 Feb 2025 20:10:00 +0000
Message-ID: <378920.patch.474b88cab98d@nixpkgs.nixlore.dev>
In-Reply-To: <378920@nixpkgs.nixlore.dev>
References: <378920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378920/commits/474b88cab98daa663336bc2b2b44d85efb1f8bec
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nodezator/package.nix | 37 +++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/no/nodezator/package.nix

diff --git a/pkgs/by-name/no/nodezator/package.nix b/pkgs/by-name/no/nodezator/package.nix
new file mode 100644
index 000000000000..ce27eb6e2758
--- /dev/null
+++ b/pkgs/by-name/no/nodezator/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "nodezator";
+  version = "1.5.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "IndieSmiths";
+    repo = "nodezator";
+    tag = "v${version}";
+    hash = "sha256-kdkOAJB7cVaayJOzof7dV9EBczEoEKXzCM7TcY8Ex5g=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    pygame-ce
+    numpy
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Generalist Python node editor";
+    homepage = "https://nodezator.com";
+    downloadPage = "https://github.com/IndiePython/nodezator";
+    changelog = "https://github.com/IndiePython/nodezator/releases/tag/v${version}";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ theobori ];
+    mainProgram = "nodezator";
+  };
+}
