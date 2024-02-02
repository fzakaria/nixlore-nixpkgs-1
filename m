From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.babeltrace: init at 1.5.11
Date: Fri, 02 Feb 2024 01:30:53 +0000
Message-ID: <285681.patch.51d77e851e49@nixpkgs.nixlore.dev>
In-Reply-To: <285681@nixpkgs.nixlore.dev>
References: <285681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285681/commits/51d77e851e49d63a8273e8f73bb78fa5423da52b
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/babeltrace/default.nix          | 14 ++++++++++++++
 pkgs/top-level/python-packages.nix                 |  2 ++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/python-modules/babeltrace/default.nix

diff --git a/pkgs/development/python-modules/babeltrace/default.nix b/pkgs/development/python-modules/babeltrace/default.nix
new file mode 100644
index 000000000000..3cfe1911fd54
--- /dev/null
+++ b/pkgs/development/python-modules/babeltrace/default.nix
@@ -0,0 +1,14 @@
+{ toPythonModule
+, python
+, babeltrace
+, swig2
+}:
+
+toPythonModule (babeltrace.overrideAttrs ({ nativeBuildInputs ? [ ], configureFlags ? [ ], ... }: {
+  nativeBuildInputs = nativeBuildInputs ++ [ swig2 ];
+
+  configureFlags = configureFlags ++ [ "--enable-python-bindings" ];
+
+  PYTHON = "${python.pythonOnBuildForHost}/bin/python";
+  PYTHON_CONFIG = "${python.pythonOnBuildForHost}/bin/python-config";
+}))
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fd177bfe609a..97115108d998 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1284,6 +1284,8 @@ self: super: with self; {
 
   babelgladeextractor = callPackage ../development/python-modules/babelgladeextractor { };
 
+  babeltrace = callPackage ../development/python-modules/babeltrace { inherit (pkgs) babeltrace; };
+
   babeltrace2 = callPackage ../development/python-modules/babeltrace2 { inherit (pkgs) babeltrace2; };
 
   bambi = callPackage ../development/python-modules/bambi { };
