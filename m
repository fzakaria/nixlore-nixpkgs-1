From: "cryptoluks" <9020527+cryptoluks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] semgrep-search: init at 1.1.0
Date: Fri, 28 Feb 2025 13:55:22 +0000
Message-ID: <385804.patch.5505f82a8208@nixpkgs.nixlore.dev>
In-Reply-To: <385804@nixpkgs.nixlore.dev>
References: <385804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385804/commits/5505f82a82083de94beecb2763a6376916782ead
X-GitHub-Login: cryptoluks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/semgrep-search/package.nix | 44 ++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/se/semgrep-search/package.nix

diff --git a/pkgs/by-name/se/semgrep-search/package.nix b/pkgs/by-name/se/semgrep-search/package.nix
new file mode 100644
index 000000000000..8a2b664f5d92
--- /dev/null
+++ b/pkgs/by-name/se/semgrep-search/package.nix
@@ -0,0 +1,44 @@
+{
+  fetchFromGitHub,
+  lib,
+  python3Packages,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "semgrep-search";
+  version = "1.1.0";
+  pyproject = true;
+  pythonRelaxDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "hnzlmnn";
+    repo = "semgrep-search";
+    tag = "v${version}";
+    hash = "sha256-Rhz7bd5YdR2l03Z9naj1ozj7HbpvEk6gd1YAJiGFL/U=";
+  };
+
+  dependencies = with python3Packages; [
+    babel
+    oras
+    poetry-core
+    pyyaml
+    requests
+    rich
+    ruamel-yaml
+    semver
+    tinydb
+    tomli
+  ];
+
+  build-system = [ python3Packages.poetry-core ];
+
+  meta = {
+    changelog = "https://github.com/hnzlmnn/semgrep-search/releases/v${version}";
+    description = "CLI tool generating semgrep rulesets using an external semgrep rules database";
+    homepage = "https://github.com/hnzlmnn/semgrep-search";
+    license = lib.licenses.gpl3;
+    longDescription = "semgrep-search generates custom YAML rulesets using an external rules database published at ghcr.io/hnzlmnn/semgrep-search-db.";
+    mainProgram = "sgs";
+    maintainers = with lib.maintainers; [ cryptoluks ];
+    platforms = lib.platforms.all;
+  };
+}
