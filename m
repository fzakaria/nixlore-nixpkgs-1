From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mkdocs-github-admonitions-plugin: init at 0.1.1
Date: Wed, 09 Jul 2025 16:17:43 +0000
Message-ID: <423828.patch.a4b84cb8055d@nixpkgs.nixlore.dev>
In-Reply-To: <423828@nixpkgs.nixlore.dev>
References: <423828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423828/commits/a4b84cb8055dc6572f007a00dd9446d20a5109c3
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/mkdocs-github-admonitions-plugin/default.nix

diff --git a/pkgs/development/python-modules/mkdocs-github-admonitions-plugin/default.nix b/pkgs/development/python-modules/mkdocs-github-admonitions-plugin/default.nix
new file mode 100644
index 000000000000..4d0efe442238
--- /dev/null
+++ b/pkgs/development/python-modules/mkdocs-github-admonitions-plugin/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  hatchling,
+  mkdocs,
+  pytestCheckHook,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "mkdocs-github-admonitions-plugin";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "PGijsbers";
+    repo = "admonitions";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-fhnpgagYYLt4eCxNOlnMIjZknlmzkTEfuhIcPiGXCq4=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ mkdocs ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "admonitions" ];
+
+  meta = {
+    description = "Convert GitHub-style admonitions to `mkdocs-material`-style";
+    homepage = "https://github.com/PGijsbers/admonitions";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ PerchunPak ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2602606f955b..435e7b08bf90 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9999,6 +9999,10 @@ self: super: with self; {
     callPackage ../development/python-modules/mkdocs-git-revision-date-localized-plugin
       { };
 
+  mkdocs-github-admonitions-plugin =
+    callPackage ../development/python-modules/mkdocs-github-admonitions-plugin
+      { };
+
   mkdocs-gitlab = callPackage ../development/python-modules/mkdocs-gitlab-plugin { };
 
   mkdocs-glightbox = callPackage ../development/python-modules/mkdocs-glightbox { };
