From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] python3Packages.weblate-language-data: init at 2024.5
Date: Mon, 08 Jul 2024 13:08:27 +0000
Message-ID: <325541.patch.77c26ec39dfc@nixpkgs.nixlore.dev>
In-Reply-To: <325541@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541/commits/77c26ec39dfcab489c6b55f7922023db5a605b17
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../weblate-language-data/default.nix         | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/weblate-language-data/default.nix

diff --git a/pkgs/development/python-modules/weblate-language-data/default.nix b/pkgs/development/python-modules/weblate-language-data/default.nix
new file mode 100644
index 000000000000..1566f83019dc
--- /dev/null
+++ b/pkgs/development/python-modules/weblate-language-data/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  translate-toolkit,
+}:
+
+buildPythonPackage rec {
+  pname = "weblate-language-data";
+  version = "2024.5";
+  pyproject = true;
+  build-system = [ setuptools ];
+
+  src = fetchPypi {
+    pname = "weblate_language_data";
+    inherit version;
+    hash = "sha256-kDt5ZF8cFH6HoQVlGX+jbchbwVCUIvmxHsCY3hjtjDM=";
+  };
+
+  dependencies = [ translate-toolkit ];
+
+  # No tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "weblate_language_data" ];
+
+  meta = with lib; {
+    description = "Language definitions used by Weblate";
+    homepage = "https://github.com/WeblateOrg/language-data";
+    license = licenses.mit;
+    maintainers = with maintainers; [ erictapen ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1702b6855b99..2bb1518ee344 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17373,6 +17373,8 @@ self: super: with self; {
 
   webexteamssdk = callPackage ../development/python-modules/webexteamssdk { };
 
+  weblate-language-data = callPackage ../development/python-modules/weblate-language-data { };
+
   webob = callPackage ../development/python-modules/webob { };
 
   webrtc-noise-gain = callPackage ../development/python-modules/webrtc-noise-gain { };
