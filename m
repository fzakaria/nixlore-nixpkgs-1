From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Package.lifxlan: init at 1.2.7-unstable-2025-01-07
Date: Sat, 17 Aug 2024 19:45:07 +0000
Message-ID: <335445.patch.4c39e5d8f37e@nixpkgs.nixlore.dev>
In-Reply-To: <335445@nixpkgs.nixlore.dev>
References: <335445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335445/commits/4c39e5d8f37ea0b5cfaba3f4c385ad8d3eaaf0c9
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lifxlan/default.nix        | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/lifxlan/default.nix

diff --git a/pkgs/development/python-modules/lifxlan/default.nix b/pkgs/development/python-modules/lifxlan/default.nix
new file mode 100644
index 000000000000..4e1ed0aaeb45
--- /dev/null
+++ b/pkgs/development/python-modules/lifxlan/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  bitstring,
+  ifaddr,
+}:
+
+buildPythonPackage {
+  pname = "lifxlan";
+  version = "1.2.8-unstable-2025-01-07";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mclarkk";
+    repo = "lifxlan";
+    rev = "c07e283b39fde170baf71f70f38c5b02ec7b09ab";
+    hash = "sha256-FHVqNOjbi46Dfyu4OfQBKdiDWrUAWjuwhcLvkVqw6c8=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    bitstring
+    ifaddr
+  ];
+
+  doCheck = false; # no tests
+
+  pythonImportsCheck = [ "lifxlan" ];
+
+  meta = {
+    description = "Access LIFX devices locally using the official LIFX LAN protocol";
+    homepage = "https://github.com/mclarkk/lifxlan";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 062cd4044e6b..170827adc763 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7682,6 +7682,8 @@ self: super: with self; {
 
   lifelines = callPackage ../development/python-modules/lifelines { };
 
+  lifxlan = callPackage ../development/python-modules/lifxlan { };
+
   lightgbm = callPackage ../development/python-modules/lightgbm { };
 
   lightify = callPackage ../development/python-modules/lightify { };
