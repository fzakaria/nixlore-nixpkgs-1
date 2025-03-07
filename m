From: "Tim Schubert" <dadada@dadada.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] html2print: init at 0.0.15
Date: Fri, 07 Mar 2025 15:30:27 +0000
Message-ID: <387936.patch.0ac7eb54d74e@nixpkgs.nixlore.dev>
In-Reply-To: <387936@nixpkgs.nixlore.dev>
References: <387936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387936/commits/0ac7eb54d74ee822de649553f73bdf52259c2745
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/html2print/default.nix     | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/html2print/default.nix

diff --git a/pkgs/development/python-modules/html2print/default.nix b/pkgs/development/python-modules/html2print/default.nix
new file mode 100644
index 000000000000..f5d02656ef54
--- /dev/null
+++ b/pkgs/development/python-modules/html2print/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  requests,
+  selenium,
+  webdriver-manager,
+}:
+buildPythonPackage rec {
+  pname = "html2print";
+  pyproject = true;
+  version = "0.0.15";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-AYIZeYnamnv9MyFbRmWbKFQsQPkhjYsEHaCvXvXOZ34=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    selenium
+    webdriver-manager
+    requests
+  ];
+
+  meta = with lib; {
+    description = "Python client for HTML2PDF JavaScript library";
+    homepage = "https://github.com/tree-sitter/tree-sitter-cpp";
+    license = licenses.mit;
+    maintainers = with maintainers; [ dadada ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index defee576de72..5180b3a5d455 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6134,6 +6134,8 @@ self: super: with self; {
 
   html5tagger = callPackage ../development/python-modules/html5tagger { };
 
+  html2print = callPackage ../development/python-modules/html2print { };
+
   html5-parser = callPackage ../development/python-modules/html5-parser { };
 
   htmldate = callPackage ../development/python-modules/htmldate { };
