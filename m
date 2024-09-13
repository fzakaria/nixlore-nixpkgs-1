From: "Philip Munksgaard" <philip@munksgaard.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghstack: init at 0.9.3
Date: Fri, 13 Sep 2024 12:09:39 +0000
Message-ID: <341572.patch.879738c42d49@nixpkgs.nixlore.dev>
In-Reply-To: <341572@nixpkgs.nixlore.dev>
References: <341572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341572/commits/879738c42d4961b160848b7069c72243be3d53f8
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[ghstack](https://github.com/ezyang/ghstack) is a tool for managing [stacked
diffs](https://www.stacking.dev/) on GitHub.

With suggestions by @sikmir
---
 pkgs/by-name/gh/ghstack/package.nix | 39 +++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/gh/ghstack/package.nix

diff --git a/pkgs/by-name/gh/ghstack/package.nix b/pkgs/by-name/gh/ghstack/package.nix
new file mode 100644
index 000000000000..db5fb051a26d
--- /dev/null
+++ b/pkgs/by-name/gh/ghstack/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "ghstack";
+  version = "0.9.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ezyang";
+    repo = "ghstack";
+    rev = "0c412bf0d9515e11b58cddaeb1b1d9f0b17a5295";
+    hash = "sha256-VDsYIeFL8U5anUJ9KtWhEUeuoaO2qu5K7lSnGTjxNGs=";
+  };
+
+  build-system = [ python3.pkgs.poetry-core ];
+
+  dependencies = with python3.pkgs; [
+    aiohttp
+    click
+    flake8
+    importlib-metadata
+    requests
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "ghstack" ];
+
+  meta = {
+    description = "Submit stacked diffs to GitHub on the command line";
+    homepage = "https://github.com/ezyang/ghstack";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ munksgaard ];
+    mainProgram = "ghstack";
+  };
+}
