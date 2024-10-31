From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] urlwatch: 2.28 -> 2.29
Date: Thu, 31 Oct 2024 12:30:58 +0000
Message-ID: <352591.patch.e2732e07726c@nixpkgs.nixlore.dev>
In-Reply-To: <352591@nixpkgs.nixlore.dev>
References: <352591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352591/commits/e2732e07726c6806f89be20d431590046001313d
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/urlwatch/default.nix | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/tools/networking/urlwatch/default.nix b/pkgs/tools/networking/urlwatch/default.nix
index 41767f735c56..1eec3cf0653d 100644
--- a/pkgs/tools/networking/urlwatch/default.nix
+++ b/pkgs/tools/networking/urlwatch/default.nix
@@ -1,32 +1,20 @@
 { lib
 , fetchFromGitHub
-, fetchpatch
 , python3Packages
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "urlwatch";
-  version = "2.28";
+  version = "2.29";
 
   src = fetchFromGitHub {
     owner = "thp";
     repo = "urlwatch";
     rev = version;
-    hash = "sha256-dGohG2+HrsuKegPAn1fmpLYPpovEEUsx+C/0sp2/cX0=";
+    hash = "sha256-X1UR9JrQuujOIUg87W0YqfXsM3A5nttWjjJMIe3hgk8=";
   };
 
-  patches = [
-    # lxml 5 compatibility fix
-    # FIXME: remove in next release
-    (fetchpatch {
-      url = "https://github.com/thp/urlwatch/commit/123de66d019aef7fc18fab6d56cc2a54d81fea3f.patch";
-      excludes = [ "CHANGELOG.md" ];
-      hash = "sha256-C9qb6TYeNcdszunE2B5DWRyXyqnANd32H7m9KmidCD0=";
-    })
-  ];
-
   propagatedBuildInputs = with python3Packages; [
-    appdirs
     cssselect
     jq
     keyring
@@ -35,6 +23,7 @@ python3Packages.buildPythonApplication rec {
     matrix-client
     minidb
     playwright
+    platformdirs
     pushbullet-py
     pycodestyle
     pyyaml
