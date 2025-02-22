From: "Treelar" <me@treelar.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rtslib: change format to pyproject
Date: Sat, 22 Feb 2025 21:11:14 +0000
Message-ID: <384347.patch.67c4e684e539@nixpkgs.nixlore.dev>
In-Reply-To: <384347@nixpkgs.nixlore.dev>
References: <384347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384347/commits/67c4e684e5397e56716fb682e702847a3ecd7bfd
X-GitHub-Login: ninjawarrior1337
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rtslib/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/rtslib/default.nix b/pkgs/development/python-modules/rtslib/default.nix
index 92011d627778..cb8be29467da 100644
--- a/pkgs/development/python-modules/rtslib/default.nix
+++ b/pkgs/development/python-modules/rtslib/default.nix
@@ -5,12 +5,14 @@
   six,
   pyudev,
   pygobject3,
+  hatchling,
+  hatch-vcs,
 }:
 
 buildPythonPackage rec {
   pname = "rtslib";
   version = "2.2.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "open-iscsi";
@@ -19,6 +21,11 @@ buildPythonPackage rec {
     hash = "sha256-lBYckQlnvIQ6lSENctYsMhzULi1MJAVUyF06Ul56LzA=";
   };
 
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
   propagatedBuildInputs = [
     six
     pyudev
