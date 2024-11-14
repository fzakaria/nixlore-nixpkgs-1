From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.terminaltables3: init at 4.0.0
Date: Thu, 14 Nov 2024 12:30:33 +0000
Message-ID: <355896.patch.2da964167a79@nixpkgs.nixlore.dev>
In-Reply-To: <355896@nixpkgs.nixlore.dev>
References: <355896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355896/commits/2da964167a79221a2daab6f19b4bcedc71b6c22f
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../terminaltables3/default.nix               | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/terminaltables3/default.nix

diff --git a/pkgs/development/python-modules/terminaltables3/default.nix b/pkgs/development/python-modules/terminaltables3/default.nix
new file mode 100644
index 000000000000..2cb37660bd79
--- /dev/null
+++ b/pkgs/development/python-modules/terminaltables3/default.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  poetry-core,
+}:
+
+buildPythonPackage rec {
+  pname = "terminaltables3";
+  version = "4.0.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-Tj7v4gmqiQBaCjTRUlc5QkVpcp7im15kqN1Rxevat38=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  meta = {
+    description = "Display simple tables in terminals";
+    homepage = "https://github.com/matthewdeanmartin/terminaltables3";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ itepastra ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5562b7ea464a..11e6eabfd61f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15702,6 +15702,8 @@ self: super: with self; {
 
   terminaltables = callPackage ../development/python-modules/terminaltables { };
 
+  terminaltables3 = callPackage ../development/python-modules/terminaltables3 { };
+
   terminaltexteffects = callPackage ../development/python-modules/terminaltexteffects { };
 
   termplotlib = callPackage ../development/python-modules/termplotlib { };
