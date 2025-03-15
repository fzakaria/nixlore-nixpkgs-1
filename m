From: "daspk04" <dpratyush.k@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] python312Packages.gilknocker: init at 0.4.1.post6
Date: Sat, 15 Mar 2025 12:44:00 +0000
Message-ID: <390122.patch.8f3b7aff5000@nixpkgs.nixlore.dev>
In-Reply-To: <390122@nixpkgs.nixlore.dev>
References: <390122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390122/commits/8f3b7aff5000b6bd63936e65ccbb1ec31f779c50
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a6ea58f22e9e356a4ceea79aade5ab78a644e21d)
---
 .../python-modules/gilknocker/default.nix     | 69 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/development/python-modules/gilknocker/default.nix

diff --git a/pkgs/development/python-modules/gilknocker/default.nix b/pkgs/development/python-modules/gilknocker/default.nix
new file mode 100644
index 000000000000..4d8e826e16b9
--- /dev/null
+++ b/pkgs/development/python-modules/gilknocker/default.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  pkg-config,
+  rustc,
+  rustPlatform,
+
+  # tests
+  numpy,
+  pytestCheckHook,
+  pytest-benchmark,
+  pytest-rerunfailures,
+}:
+
+buildPythonPackage rec {
+  pname = "gilknocker";
+  version = "0.4.1.post6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "milesgranger";
+    repo = "gilknocker";
+    tag = "v${version}";
+    hash = "sha256-jJOI7hlm6kcqfBbM56y5mKD+lJe0g+qAQpDF7ePM+GM=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit src;
+
+    name = "${pname}-${version}";
+    hash = "sha256-cUv0CT8d6Nxjzh/S/hY9jcpeFX/5KvBxSkqOkt4htyU=";
+  };
+
+  nativeBuildInputs =
+    with rustPlatform;
+    [
+      cargoSetupHook
+      maturinBuildHook
+    ]
+    ++ [
+      pkg-config
+      rustc
+    ];
+
+  pythonImportsCheck = [
+    "gilknocker"
+  ];
+
+  nativeCheckInputs = [
+    numpy
+    pytestCheckHook
+    pytest-benchmark
+    pytest-rerunfailures
+  ];
+
+  meta = {
+    description = "Knock on the Python GIL, determine how busy it is";
+    homepage = "https://github.com/milesgranger/gilknocker";
+    changelog = "https://github.com/milesgranger/gilknocker/releases/tag/v${version}";
+    license = with lib.licenses; [
+      mit
+      unlicense
+    ];
+    maintainers = with lib.maintainers; [ daspk04 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a30459b52e51..96e7427c0324 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5163,6 +5163,8 @@ self: super: with self; {
 
   gidgethub = callPackage ../development/python-modules/gidgethub { };
 
+  gilknocker = callPackage ../development/python-modules/gilknocker { };
+
   gin-config = callPackage ../development/python-modules/gin-config { };
 
   gios = callPackage ../development/python-modules/gios { };
