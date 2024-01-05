From: "esthromeris" <esthromeris@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] wikitools3: init at 3.0.1
Date: Fri, 05 Jan 2024 10:17:45 +0000
Message-ID: <278911.patch.f838ade6b8e9@nixpkgs.nixlore.dev>
In-Reply-To: <278911@nixpkgs.nixlore.dev>
References: <278911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278911/commits/f838ade6b8e9c64649d03acdeb952f241f11b052
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wikitools3/default.nix     | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/wikitools3/default.nix

diff --git a/pkgs/development/python-modules/wikitools3/default.nix b/pkgs/development/python-modules/wikitools3/default.nix
new file mode 100644
index 000000000000..cd1cbe3260e1
--- /dev/null
+++ b/pkgs/development/python-modules/wikitools3/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, python3
+, fetchPypi
+}:
+
+python3.pkgs.buildPythonPackage rec {
+  pname = "wikitools3";
+  version = "3.0.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-tJPmgG+xmFrRrylMVjZK66bqZ6NmVTvBG2W39SedABI=";
+  };
+
+  nativeBuildInputs = [
+    python3.pkgs.poetry-core
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    poster3
+  ];
+
+  pythonImportsCheck = [ "wikitools3" ];
+
+  meta = with lib; {
+    description = "Python package for interacting with a MediaWiki wiki. It is used by WikiTeam for archiving MediaWiki wikis";
+    homepage = "https://pypi.org/project/wikitools3";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ TheBrainScrambler ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 98168db18218..f55787d42fcd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16047,6 +16047,8 @@ self: super: with self; {
 
   wikitextparser = callPackage ../development/python-modules/wikitextparser { };
 
+  wikitools3 = callPackage ../development/python-modules/wikitools3 { };
+
   willow = callPackage ../development/python-modules/willow { };
 
   winacl = callPackage ../development/python-modules/winacl { };
