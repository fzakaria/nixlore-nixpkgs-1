From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] python3Packages.flet-desktop: init
Date: Fri, 27 Dec 2024 17:59:15 +0000
Message-ID: <368599.patch.e52080a8b950@nixpkgs.nixlore.dev>
In-Reply-To: <368599@nixpkgs.nixlore.dev>
References: <368599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368599/commits/e52080a8b950fe52bf08f631e022ce11ab001c85
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 .../python-modules/flet-cli/default.nix       |  2 +
 .../python-modules/flet-desktop/default.nix   | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/flet-desktop/default.nix

diff --git a/pkgs/development/python-modules/flet-cli/default.nix b/pkgs/development/python-modules/flet-cli/default.nix
index f6e4f971e544..37b0705cc483 100644
--- a/pkgs/development/python-modules/flet-cli/default.nix
+++ b/pkgs/development/python-modules/flet-cli/default.nix
@@ -7,6 +7,7 @@
   poetry-core,
 
   flet,
+  flet-desktop,
   qrcode,
   toml,
   watchdog,
@@ -23,6 +24,7 @@ buildPythonPackage rec {
 
   dependencies = [
     flet
+    flet-desktop
     qrcode
     toml
     watchdog
diff --git a/pkgs/development/python-modules/flet-desktop/default.nix b/pkgs/development/python-modules/flet-desktop/default.nix
new file mode 100644
index 000000000000..cedf0ecaa113
--- /dev/null
+++ b/pkgs/development/python-modules/flet-desktop/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  flet-client-flutter,
+
+  # build-system
+  poetry-core,
+
+  flet,
+}:
+
+buildPythonPackage rec {
+  pname = "flet-desktop";
+  inherit (flet-client-flutter) version src;
+  pyproject = true;
+
+  sourceRoot = "${src.name}/sdk/python/packages/flet-desktop";
+
+  build-system = [ poetry-core ];
+
+  dependencies = [ flet ];
+
+  _flet_setup_view = ''
+    if 'FLET_VIEW_PATH' not in os.environ:
+      os.environ['FLET_VIEW_PATH'] = '${flet-client-flutter}/bin'
+  '';
+  postPatch = ''
+    echo "$_flet_setup_view" >> src/flet_desktop/__init__.py
+  '';
+
+  pythonImportsCheck = [ "flet_desktop" ];
+
+  meta = {
+    description = "Compiled Flutter Flet desktop client.";
+    homepage = "https://flet.dev/";
+    changelog = "https://github.com/flet-dev/flet/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      heyimnova
+      lucasew
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4c22310ee0c4..71a6360e885e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4778,6 +4778,8 @@ self: super: with self; {
 
   flet-cli = callPackage ../development/python-modules/flet-cli { };
 
+  flet-desktop = callPackage ../development/python-modules/flet-desktop { };
+
   flexcache = callPackage ../development/python-modules/flexcache { };
 
   flexit-bacnet = callPackage ../development/python-modules/flexit-bacnet { };
