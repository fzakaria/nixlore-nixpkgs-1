From: "Anthony Rabbito" <hello@anthonyrabbito.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feat(python-modules): mkdocs-techdocs-core init at 1.2.3
Date: Wed, 18 Oct 2023 20:06:21 +0000
Message-ID: <261906.patch.4d4f1d53612c@nixpkgs.nixlore.dev>
In-Reply-To: <261906@nixpkgs.nixlore.dev>
References: <261906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261906/commits/4d4f1d53612c3850dd7f5ecec2388e82ab2c6380
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mkdocs-techdocs-core/default.nix          | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/mkdocs-techdocs-core/default.nix

diff --git a/pkgs/development/python-modules/mkdocs-techdocs-core/default.nix b/pkgs/development/python-modules/mkdocs-techdocs-core/default.nix
new file mode 100644
index 000000000000..a4b027baade0
--- /dev/null
+++ b/pkgs/development/python-modules/mkdocs-techdocs-core/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, mkdocs
+, pymdown-extensions
+}:
+
+buildPythonPackage rec {
+  pname = "mkdocs-techdocs-core";
+  version = "1.2.3";
+
+  src = fetchFromGitHub {
+    owner = "backstage";
+    repo = "mkdocs-techdocs-core";
+    rev = "b91a812ea3ee72beaa349cd66674f487d79e2241";
+    hash = "sha256-IvQaItBglOXdXXqpklLvlxav+xeAWMdelWffY3evAX8=";
+  };
+
+  propagatedBuildInputs = [
+    mkdocs
+    pymdown-extensions
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "The core MkDocs plugin used by Backstage's TechDocs";
+    homepage = "https://github.com/backstage/mkdocs-techdocs-core";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ anthr76 ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bc2b87870c49..d6cf8e009a56 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6849,6 +6849,8 @@ self: super: with self; {
   mkdocstrings-python = callPackage ../development/python-modules/mkdocstrings-python { };
 
   mkdocs-mermaid2-plugin = callPackage ../development/python-modules/mkdocs-mermaid2-plugin { };
+  
+  mkdocs-techodocs-core = callPackage ../development/python-modules/mkdocs-techdocs-core { };
 
   mkl-service = callPackage ../development/python-modules/mkl-service { };
 
