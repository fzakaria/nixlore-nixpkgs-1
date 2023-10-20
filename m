From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.tvdb-api: rename from tvdb_api
Date: Fri, 20 Oct 2023 09:36:15 +0000
Message-ID: <262250.patch.deef8ff2936e@nixpkgs.nixlore.dev>
In-Reply-To: <262250@nixpkgs.nixlore.dev>
References: <262250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262250/commits/deef8ff2936e9db2845c68d4ebb2bce8281ff76c
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tvdb-api/default.nix       | 32 +++++++++++++++++++
 .../python-modules/tvdb_api/default.nix       | 32 -------------------
 pkgs/tools/misc/tvnamer/default.nix           |  2 +-
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 35 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/development/python-modules/tvdb-api/default.nix
 delete mode 100644 pkgs/development/python-modules/tvdb_api/default.nix

diff --git a/pkgs/development/python-modules/tvdb-api/default.nix b/pkgs/development/python-modules/tvdb-api/default.nix
new file mode 100644
index 000000000000..bec0964acc0d
--- /dev/null
+++ b/pkgs/development/python-modules/tvdb-api/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, requests-cache
+, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "tvdb-api";
+  version = "3.2.0-beta";
+
+  src = fetchFromGitHub {
+    owner = "dbr";
+    repo = "tvdb_api";
+    rev = "ce0382181a9e08a5113bfee0fed2c78f8b1e613f";
+    hash = "sha256-poUuwySr6+8U9PIHhqFaR7nXzh8kSaW7mZkuKTUJKj8=";
+  };
+
+  propagatedBuildInputs = [ requests-cache ];
+
+  nativeCheckInputs = [ pytest ];
+
+  # requires network access
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Simple to use TVDB (thetvdb.com) API in Python";
+    homepage = "https://github.com/dbr/tvdb_api";
+    license = licenses.unlicense;
+    maintainers = with maintainers; [ peterhoeg ];
+  };
+}
diff --git a/pkgs/development/python-modules/tvdb_api/default.nix b/pkgs/development/python-modules/tvdb_api/default.nix
deleted file mode 100644
index 0e05aa041dba..000000000000
--- a/pkgs/development/python-modules/tvdb_api/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, requests-cache
-, pytest
-}:
-
-buildPythonPackage rec {
-  pname = "tvdb_api";
-  version = "3.2.0-beta";
-
-  src = fetchFromGitHub {
-    owner = "dbr";
-    repo = "tvdb_api";
-    rev = "ce0382181a9e08a5113bfee0fed2c78f8b1e613f";
-    hash = "sha256-poUuwySr6+8U9PIHhqFaR7nXzh8kSaW7mZkuKTUJKj8=";
-  };
-
-  propagatedBuildInputs = [ requests-cache ];
-
-  nativeCheckInputs = [ pytest ];
-
-  # requires network access
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Simple to use TVDB (thetvdb.com) API in Python";
-    homepage = "https://github.com/dbr/tvdb_api";
-    license = licenses.unlicense;
-    maintainers = with maintainers; [ peterhoeg ];
-  };
-}
diff --git a/pkgs/tools/misc/tvnamer/default.nix b/pkgs/tools/misc/tvnamer/default.nix
index 459e3889efc6..a2d5c9e87a4a 100644
--- a/pkgs/tools/misc/tvnamer/default.nix
+++ b/pkgs/tools/misc/tvnamer/default.nix
@@ -38,7 +38,7 @@ pypkgs.buildPythonApplication rec {
     sha256 = "dc2ea8188df6ac56439343630466b874c57756dd0b2538dd8e7905048f425f04";
   };
 
-  propagatedBuildInputs = with pypkgs; [ tvdb_api ];
+  propagatedBuildInputs = with pypkgs; [ tvdb-api ];
 
   # no tests from pypi
   doCheck = false;
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 6d28fd6dc2f1..ea4214c5c790 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -402,6 +402,7 @@ mapAliases ({
   TheanoWithoutCuda = theanoWithoutCuda; # added 2023-02-19
   transip = throw "transip has been removed because it is no longer maintained. TransIP SOAP V5 API was marked as deprecated"; # added 2023-02-27
   tumpa = throw "tumpa was promoted to a top-level attribute"; # added 2022-11-19
+  tvdb_api = tvdb-api; # added 2023-10-20
   tvnamer = throw "tvnamer was moved to pkgs.tvnamer"; # added 2021-07-05
   types-cryptography = throw "types-cryptography has been removed because it is obsolete since cryptography version 3.4.4."; # added 2022-05-30
   types-paramiko = throw "types-paramiko has been removed because it was unused."; # added 2022-05-30
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0dd42931c495..c37c339fbf33 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14135,7 +14135,7 @@ self: super: with self; {
 
   tuyaha = callPackage ../development/python-modules/tuyaha { };
 
-  tvdb_api = callPackage ../development/python-modules/tvdb_api { };
+  tvdb-api = callPackage ../development/python-modules/tvdb-api { };
 
   tweedledum = callPackage ../development/python-modules/tweedledum { };
 
