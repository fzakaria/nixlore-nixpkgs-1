From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python312Packages.rtslib: 2.2.0 -> 2.2.2
Date: Fri, 14 Mar 2025 16:52:09 +0000
Message-ID: <389871.patch.e4ffd9c09c69@nixpkgs.nixlore.dev>
In-Reply-To: <389871@nixpkgs.nixlore.dev>
References: <389871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389871/commits/e4ffd9c09c6944acfdc4ce006a551a5d20e9fb33
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rtslib/default.nix         | 33 ++++++++++++++-----
 1 file changed, 24 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/rtslib/default.nix b/pkgs/development/python-modules/rtslib/default.nix
index 814e7515b543..3ee775443e85 100644
--- a/pkgs/development/python-modules/rtslib/default.nix
+++ b/pkgs/development/python-modules/rtslib/default.nix
@@ -2,23 +2,31 @@
   lib,
   fetchFromGitHub,
   buildPythonPackage,
+
+  # build-system
   hatchling,
   hatch-vcs,
-  six,
+
+  # dependencies
   pyudev,
-  pygobject3,
 }:
 
 buildPythonPackage rec {
   pname = "rtslib";
-  version = "2.2.0";
+  version = "2.2.2";
   pyproject = true;
 
+  # TypeError: 'method' object does not support the context manager protocol
+  postPatch = ''
+    substituteInPlace rtslib/root.py \
+      --replace-fail "Path(restore_file).open" "Path(restore_file).open('r')"
+  '';
+
   src = fetchFromGitHub {
     owner = "open-iscsi";
     repo = "${pname}-fb";
     tag = "v${version}";
-    hash = "sha256-lBYckQlnvIQ6lSENctYsMhzULi1MJAVUyF06Ul56LzA=";
+    hash = "sha256-FuXO/yGZBR+QRvB5s1tE77hjnisSfjjHSCPLvGJOYdM=";
   };
 
   build-system = [
@@ -27,16 +35,23 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    six
     pyudev
-    pygobject3
   ];
 
-  meta = with lib; {
+  postInstall = ''
+    install -Dm555 scripts/targetctl -t $out/bin
+  '';
+
+  # No tests
+  doCheck = false;
+
+  meta = {
     description = "Python object API for managing the Linux LIO kernel target";
     mainProgram = "targetctl";
     homepage = "https://github.com/open-iscsi/rtslib-fb";
-    license = licenses.asl20;
-    platforms = platforms.linux;
+    changelog = "https://github.com/open-iscsi/rtslib-fb/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    mainProgram = "targetctl";
   };
 }
