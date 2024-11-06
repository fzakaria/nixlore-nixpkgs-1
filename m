From: "aftix" <aftix@aftix.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghstack: init at 0.9.4
Date: Wed, 06 Nov 2024 23:09:12 +0000
Message-ID: <354100.patch.3287f92b0c7a@nixpkgs.nixlore.dev>
In-Reply-To: <354100@nixpkgs.nixlore.dev>
References: <354100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354100/commits/3287f92b0c7afa2605a63d9d319b09a794e774bf
X-GitHub-Login: aftix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghstack/package.nix | 38 +++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/gh/ghstack/package.nix

diff --git a/pkgs/by-name/gh/ghstack/package.nix b/pkgs/by-name/gh/ghstack/package.nix
new file mode 100644
index 000000000000..59f0124dd553
--- /dev/null
+++ b/pkgs/by-name/gh/ghstack/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+  nix-update-script,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "ghstack";
+  version = "0.9.4";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-DgJOju8y66CXB1rn28fcrCIhRZiLlqPEw8S4+aO/8ss=";
+  };
+
+  build-system = [ python3Packages.poetry-core ];
+
+  dependencies = with python3Packages; [
+    aiohttp
+    click
+    flake8
+    requests
+    typing-extensions
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Conveniently submit stacks of diffs to GitHub as separate pull requests";
+    homepage = "https://pypi.org/project/ghstack";
+    license = licenses.mit;
+    sourceProvenance = [ sourceTypes.fromSource ];
+    maintainers = with maintainers; [ aftix ];
+    mainProgram = "ghstack";
+    platforms = platforms.all;
+  };
+}
