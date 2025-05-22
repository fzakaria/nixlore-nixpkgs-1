From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.newspaper3k: init at 0.2.8
Date: Thu, 22 May 2025 02:59:27 +0000
Message-ID: <409626.patch.e54fd3c32a37@nixpkgs.nixlore.dev>
In-Reply-To: <409626@nixpkgs.nixlore.dev>
References: <409626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409626/commits/e54fd3c32a37768ef5b8ee2ccf2bc823e33da45c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/newspaper3k/default.nix    | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/newspaper3k/default.nix

diff --git a/pkgs/development/python-modules/newspaper3k/default.nix b/pkgs/development/python-modules/newspaper3k/default.nix
new file mode 100644
index 000000000000..d3db2a05831a
--- /dev/null
+++ b/pkgs/development/python-modules/newspaper3k/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  feedparser,
+  requests,
+  pillow,
+  tldextract,
+  lxml,
+  lxml-html-clean,
+  beautifulsoup4,
+  python-dateutil,
+}:
+
+buildPythonPackage rec {
+  pname = "newspaper3k";
+  version = "0.2.8";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-nxvT4ftI9ADHFav4dcx7Cme33c2H9Qya7rj8u72QBPs=";
+  };
+
+  dependencies = [
+    feedparser
+    requests
+    pillow
+    tldextract
+    lxml
+    lxml-html-clean
+    beautifulsoup4
+    python-dateutil
+  ];
+
+  pythonImportsCheck = [ "newspaper" ];
+
+  meta = {
+    description = "Simplified python article discovery & extraction";
+    homepage = "https://pypi.org/project/newspaper3k";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ emaryn ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index db00c2c12939..a4f0278ef389 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9971,6 +9971,8 @@ self: super: with self; {
 
   newick = callPackage ../development/python-modules/newick { };
 
+  newspaper3k = callPackage ../development/python-modules/newspaper3k { };
+
   newversion = callPackage ../development/python-modules/newversion { };
 
   nexia = callPackage ../development/python-modules/nexia { };
@@ -11239,6 +11241,8 @@ self: super: with self; {
 
   pip-chill = callPackage ../development/python-modules/pip-chill { };
 
+  pip-install-test = callPackage ../development/python-modules/pip-install-test { };
+
   pip-requirements-parser = callPackage ../development/python-modules/pip-requirements-parser { };
 
   pip-system-certs = callPackage ../development/python-modules/pip-system-certs { };
