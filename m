From: "Gaute Ravndal" <gaute.ravndal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-annex-remote-googledrive: add missing distutils dependency
Date: Fri, 06 Sep 2024 14:32:38 +0000
Message-ID: <340108.patch.8ce786ec86be@nixpkgs.nixlore.dev>
In-Reply-To: <340108@nixpkgs.nixlore.dev>
References: <340108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340108/commits/8ce786ec86be946643567fbfeff9fb44251d77b3
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-annex-remote-googledrive/default.nix           |  2 ++
 pkgs/top-level/all-packages.nix                        | 10 +---------
 2 files changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/version-management/git-annex-remote-googledrive/default.nix b/pkgs/applications/version-management/git-annex-remote-googledrive/default.nix
index 51ca2dbba4a9..03bd655adcdc 100644
--- a/pkgs/applications/version-management/git-annex-remote-googledrive/default.nix
+++ b/pkgs/applications/version-management/git-annex-remote-googledrive/default.nix
@@ -7,6 +7,7 @@
 , humanfriendly
 , tenacity
 , setuptools
+, distutils
 }:
 
 buildPythonApplication rec {
@@ -27,6 +28,7 @@ buildPythonApplication rec {
     gitpython
     tenacity
     humanfriendly
+    distutils
   ];
 
   # while git-annex does come with a testremote command that *could* be used,
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 283595a80944..aace7cf18ea9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2211,15 +2211,7 @@ with pkgs;
     humanfriendly;
   };
 
-  git-annex-remote-googledrive = callPackage ../applications/version-management/git-annex-remote-googledrive {
-    inherit (python3Packages)
-    buildPythonApplication
-    annexremote
-    drivelib
-    gitpython
-    tenacity
-    humanfriendly;
-  };
+  git-annex-remote-googledrive = python3Packages.callPackage ../applications/version-management/git-annex-remote-googledrive { };
 
   git-annex-remote-rclone = callPackage ../applications/version-management/git-annex-remote-rclone { };
 
