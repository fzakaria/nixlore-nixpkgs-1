From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pytest-freezer: 0.4.8 -> 0.4.9
Date: Mon, 23 Dec 2024 08:14:02 +0000
Message-ID: <367579.patch.63736fd9dcbc@nixpkgs.nixlore.dev>
In-Reply-To: <367579@nixpkgs.nixlore.dev>
References: <367579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367579/commits/63736fd9dcbc1770c1732c8a470cbc22b67021b1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: pytest-dev/pytest-freezer@refs/tags/0.4.8...0.4.9

Changelog: https://github.com/pytest-dev/pytest-freezer/releases/tag/0.4.9
---
 .../python-modules/pytest-freezer/default.nix        | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-freezer/default.nix b/pkgs/development/python-modules/pytest-freezer/default.nix
index b49e0371f08b..9f5e8f724dcf 100644
--- a/pkgs/development/python-modules/pytest-freezer/default.nix
+++ b/pkgs/development/python-modules/pytest-freezer/default.nix
@@ -11,23 +11,23 @@
 
 buildPythonPackage rec {
   pname = "pytest-freezer";
-  version = "0.4.8";
-  format = "pyproject";
+  version = "0.4.9";
+  pyproject = true;
 
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "pytest-dev";
-    repo = pname;
+    repo = "pytest-freezer";
     tag = version;
-    hash = "sha256-Eak6LNoyu2wvZbPaBBUO0UkyB9vni8YbsADGK0as7Cg=";
+    hash = "sha256-WJGwkON/RAiUiGzNkeqjzch4CEr6mPXij5dqz1ncRXs=";
   };
 
-  nativeBuildInputs = [ flit-core ];
+  build-system = [ flit-core ];
 
   buildInputs = [ pytest ];
 
-  propagatedBuildInputs = [ freezegun ];
+  dependencies = [ freezegun ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
