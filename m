From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pywikibot: init at 9.5.0
Date: Wed, 07 Aug 2024 19:46:41 +0000
Message-ID: <333068.patch.6bb49a52f3d6@nixpkgs.nixlore.dev>
In-Reply-To: <333068@nixpkgs.nixlore.dev>
References: <333068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333068/commits/6bb49a52f3d68917c28652263ae23348f9b92c2d
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pywikibot/default.nix      | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/pywikibot/default.nix

diff --git a/pkgs/development/python-modules/pywikibot/default.nix b/pkgs/development/python-modules/pywikibot/default.nix
new file mode 100644
index 000000000000..ab10a6e71eeb
--- /dev/null
+++ b/pkgs/development/python-modules/pywikibot/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  mwparserfromhell,
+  requests,
+  packaging,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "pywikibot";
+  version = "9.5.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-ZUOsiadQ2zekQDc+wc9MvNgLBXQkguvrDufpC8+1kLo=";
+  };
+
+  propagatedBuildInputs = [
+    mwparserfromhell
+    requests
+    packaging
+  ];
+
+  # Tests attempt to install a tool using pip, which fails due to the sandbox
+  doCheck = false;
+
+  pythonImportsCheck = [ "pywikibot" ];
+
+  meta = {
+    description = "Python MediaWiki bot framework";
+    mainProgram = "pwb";
+    homepage = "https://www.mediawiki.org/wiki/Manual:Pywikibot";
+    changelog = "https://doc.wikimedia.org/pywikibot/master/changelog.html";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tomodachi94 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 251571df44b8..b494e5744d45 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13132,6 +13132,8 @@ self: super: with self; {
 
   pywfa = callPackage ../development/python-modules/pywfa { };
 
+  pywikibot = callPackage ../development/python-modules/pywikibot { };
+
   pywilight = callPackage ../development/python-modules/pywilight { };
 
   pywinrm = callPackage ../development/python-modules/pywinrm { };
