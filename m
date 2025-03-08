From: "Henrik Lievonen" <henrik.lievonen@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] factorio-mod-manager: add
Date: Sat, 08 Mar 2025 20:20:12 +0000
Message-ID: <388287.patch.314664c5ce7d@nixpkgs.nixlore.dev>
In-Reply-To: <388287@nixpkgs.nixlore.dev>
References: <388287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388287/commits/314664c5ce7d1333f5fcba7f5edf2c3e7eb34860
X-GitHub-Login: henkkuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fa/factorio-mod-manager/package.nix       | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/fa/factorio-mod-manager/package.nix

diff --git a/pkgs/by-name/fa/factorio-mod-manager/package.nix b/pkgs/by-name/fa/factorio-mod-manager/package.nix
new file mode 100644
index 000000000000..9abee335300c
--- /dev/null
+++ b/pkgs/by-name/fa/factorio-mod-manager/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "factorio-mod-manager";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "henkkuli";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-/zdoiX1V5BBjkaGpKPVIQS90JweydmEHslClTzCYo3Q=";
+  };
+
+  pyproject = true;
+  build-system = [ python3Packages.setuptools ];
+
+  propagatedBuildInputs = [
+    python3Packages.requests
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/henkkuli/Factorio-Mod-Manager";
+    description = "A command-line tool for managing Factorio mods with dependency resolution and version locking, intended especially for server admins";
+    license = licenses.gpl3;
+    maintainers = [
+      maintainers.henkkuli
+    ];
+    mainProgram = "fmm";
+  };
+}
