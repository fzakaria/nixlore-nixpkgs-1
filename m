From: "Anthony Rabbito" <hello@anthonyrabbito.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] feat(python-modules): mkdocs-monorepo-plugin init at 1.0.5
Date: Wed, 18 Oct 2023 19:58:04 +0000
Message-ID: <261899.patch.39302f4f0157@nixpkgs.nixlore.dev>
In-Reply-To: <261899@nixpkgs.nixlore.dev>
References: <261899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261899/commits/39302f4f0157c561c41e486c8dd41aed481c6de3
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mkdocs-monorepo-plugin/default.nix        | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/mkdocs-monorepo-plugin/default.nix

diff --git a/pkgs/development/python-modules/mkdocs-monorepo-plugin/default.nix b/pkgs/development/python-modules/mkdocs-monorepo-plugin/default.nix
new file mode 100644
index 000000000000..a81f92c5182c
--- /dev/null
+++ b/pkgs/development/python-modules/mkdocs-monorepo-plugin/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, mkdocs
+, pymdown-extensions
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "mkdocs-monorepo-plugin";
+  version = "1.0.5";
+
+  src = fetchFromGitHub {
+    owner = "backstage";
+    repo = "mkdocs-monorepo-plugin";
+    rev = "c778b3010eb986a2f3b719bc7a3d29d86236c238";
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
+    description = "Build multiple documentation folders in a single Mkdocs.";
+    homepage = "https://github.com/backstage/mkdocs-monorepo-plugin";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ anthr76 ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bc2b87870c49..2cfcb5271caf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6850,6 +6850,8 @@ self: super: with self; {
 
   mkdocs-mermaid2-plugin = callPackage ../development/python-modules/mkdocs-mermaid2-plugin { };
 
+  mkdocs-monorepo-plugin = callPackage ../development/python-modules/mkdocs-monorepo-plugin { };
+
   mkl-service = callPackage ../development/python-modules/mkl-service { };
 
   ml-collections = callPackage ../development/python-modules/ml-collections { };
