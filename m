From: "Yechiel Worenklein" <41305372+yechielw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] git-dump: init at 1.0.8 A tool to dump a git repository from a website.
Date: Tue, 11 Mar 2025 14:29:26 +0000
Message-ID: <388988.patch.74b4cf683390@nixpkgs.nixlore.dev>
In-Reply-To: <388988@nixpkgs.nixlore.dev>
References: <388988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388988/commits/74b4cf6833902ad6e1937bc2f4e8bd757a177494
X-GitHub-Login: yechielw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-dumper/package.nix | 42 ++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-dumper/package.nix

diff --git a/pkgs/by-name/gi/git-dumper/package.nix b/pkgs/by-name/gi/git-dumper/package.nix
new file mode 100644
index 000000000000..db77c3b1b9e6
--- /dev/null
+++ b/pkgs/by-name/gi/git-dumper/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "git-dumper";
+  version = "1.0.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "arthaud";
+    repo = "git-dumper";
+    rev = version;
+    hash = "sha256-XU+6Od+mC8AV+w7sd8JaMB2Lc81ekeDLDiGGNu6bU0A=";
+  };
+
+  build-system = [
+    python3.pkgs.setuptools
+  ];
+
+  dependencies = with python3.pkgs; [
+    beautifulsoup4
+    dulwich
+    pysocks
+    requests
+    requests-pkcs12
+  ];
+
+  pythonImportsCheck = [
+    "git_dumper"
+  ];
+
+  meta = {
+    description = "A tool to dump a git repository from a website";
+    homepage = "https://github.com/arthaud/git-dumper";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yechielw ];
+    mainProgram = "git-dumper";
+  };
+}
