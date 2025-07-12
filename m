From: "erdnaxe" <erdnaxe@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] suricata-language-server: init at 1.0.0
Date: Sat, 12 Jul 2025 09:57:48 +0000
Message-ID: <424553.patch.c879f4d775d0@nixpkgs.nixlore.dev>
In-Reply-To: <424553@nixpkgs.nixlore.dev>
References: <424553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424553/commits/c879f4d775d050f262c6c128cbcb7fa0b56cde90
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../su/suricata-language-server/package.nix   | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/su/suricata-language-server/package.nix

diff --git a/pkgs/by-name/su/suricata-language-server/package.nix b/pkgs/by-name/su/suricata-language-server/package.nix
new file mode 100644
index 000000000000..7e65d5586c92
--- /dev/null
+++ b/pkgs/by-name/su/suricata-language-server/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  suricata,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "suricata-language-server";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "StamusNetworks";
+    repo = "suricata-language-server";
+    tag = "v${version}";
+    hash = "sha256-4V98VHe44hBPjJ7uZuVXr7QMmeS6C6mgeJH2ZYQ1nPk=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  propagatedBuildInputs = [ suricata ];
+
+  meta = {
+    description = "Implementation of the Language Server Protocol for Suricata signatures";
+    homepage = "https://github.com/StamusNetworks/suricata-language-server";
+    changelog = "https://github.com/StamusNetworks/suricata-language-server/releases/tag/${src.tag}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ erdnaxe ];
+    mainProgram = "suricata-language-server";
+  };
+}
