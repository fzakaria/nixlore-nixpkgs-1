From: "Carlos Alexandro Becker" <caarlos0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkdocs-include-markdown-plugin: init at 6.2.2
Date: Thu, 15 Aug 2024 13:27:01 +0000
Message-ID: <334861.patch.a9636fb5fa9b@nixpkgs.nixlore.dev>
In-Reply-To: <334861@nixpkgs.nixlore.dev>
References: <334861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334861/commits/a9636fb5fa9b6f2c1d6c257b67171c9d0c9c4fcc
X-GitHub-Login: caarlos0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Carlos Alexandro Becker <caarlos0@users.noreply.github.com>
---
 .../default.nix                               | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/mkdocs-include-markdown-plugin/default.nix

diff --git a/pkgs/development/python-modules/mkdocs-include-markdown-plugin/default.nix b/pkgs/development/python-modules/mkdocs-include-markdown-plugin/default.nix
new file mode 100644
index 000000000000..61a0687010d1
--- /dev/null
+++ b/pkgs/development/python-modules/mkdocs-include-markdown-plugin/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, python3
+, fetchPypi
+}:
+
+python3.pkgs.buildPythonPackage rec {
+  pname = "mkdocs-include-markdown-plugin";
+  version = "6.2.2";
+  format = "wheel";
+
+  src = fetchPypi rec {
+    inherit version format;
+    pname = "mkdocs_include_markdown_plugin";
+    hash = "sha256-0pOVD2SZ0pRCkcp7m8SmDmUrv9PjpCtWT2zO7iaGlOc=";
+    dist = python;
+    python = "py3";
+  };
+
+  propagatedBuildInputs = [ python3.pkgs.wcmatch ];
+
+  meta = with lib; {
+    description = "Mkdocs Markdown includer plugin";
+    homepage = "https://github.com/mondeja/mkdocs-include-markdown-plugin";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ caarlos0 ];
+    changelog = "https://github.com/mondeja/mkdocs-include-markdown-plugin/releases/tag/v${version}";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d0625948c0b7..36e0c1b24a2a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7848,6 +7848,8 @@ self: super: with self; {
 
   mkdocs-gitlab = callPackage ../development/python-modules/mkdocs-gitlab-plugin { };
 
+  mkdocs-include-markdown-plugin = callPackage ../development/python-modules/mkdocs-include-markdown-plugin { };
+
   mkdocs-jupyter = callPackage ../development/python-modules/mkdocs-jupyter { };
 
   mkdocs-linkcheck = callPackage ../development/python-modules/mkdocs-linkcheck { };
