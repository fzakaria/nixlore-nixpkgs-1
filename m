From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.fissix: init at 24.4.24
Date: Sun, 28 Jul 2024 20:14:39 +0000
Message-ID: <330725.patch.c71dc0543498@nixpkgs.nixlore.dev>
In-Reply-To: <330725@nixpkgs.nixlore.dev>
References: <330725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330725/commits/c71dc05434981ab0e867e80c47c14f7050ed3f34
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fissix/default.nix         | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/fissix/default.nix

diff --git a/pkgs/development/python-modules/fissix/default.nix b/pkgs/development/python-modules/fissix/default.nix
new file mode 100644
index 000000000000..d600d8410795
--- /dev/null
+++ b/pkgs/development/python-modules/fissix/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  flit-core,
+  appdirs,
+  pytestCheckHook,
+}:
+
+let
+  version = "24.4.24";
+in
+
+buildPythonPackage {
+  pname = "fissix";
+  inherit version;
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "amyreese";
+    repo = "fissix";
+    rev = "v${version}";
+    hash = "sha256-geGctke+1PWFqJyiH1pQ0zWj9wVIjV/SQ5njOOk9gOw=";
+  };
+
+  build-system = [ flit-core ];
+
+  dependencies = [ appdirs ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  pythonImportsCheck = [ "fissix" ];
+
+  meta = {
+    description = "Backport of latest lib2to3, with enhancements";
+    homepage = "https://github.com/amyreese/fissix";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.psfl;
+    maintainers = [ lib.maintainers.emily ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3612350a139c..62c9dd08d00a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4332,6 +4332,8 @@ self: super: with self; {
 
   first = callPackage ../development/python-modules/first { };
 
+  fissix = callPackage ../development/python-modules/fissix { };
+
   fitbit = callPackage ../development/python-modules/fitbit { };
 
   fivem-api = callPackage ../development/python-modules/fivem-api { };
