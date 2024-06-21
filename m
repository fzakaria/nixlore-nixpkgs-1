From: "Matt Traudt" <sirmatt@ksu.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] grab-site: address feedback in #321601
Date: Fri, 21 Jun 2024 21:33:03 +0000
Message-ID: <321601.patch.5aa91a4b6ca3@nixpkgs.nixlore.dev>
In-Reply-To: <321601@nixpkgs.nixlore.dev>
References: <321601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321601/commits/5aa91a4b6ca3906952a4182e530363b3cfb46d7b
X-GitHub-Login: pastly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grab-site/package.nix | 8 +++++---
 pkgs/top-level/all-packages.nix       | 2 ++
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/grab-site/package.nix b/pkgs/by-name/gr/grab-site/package.nix
index a34d440de3f2..5dae8c800ca1 100644
--- a/pkgs/by-name/gr/grab-site/package.nix
+++ b/pkgs/by-name/gr/grab-site/package.nix
@@ -1,9 +1,11 @@
 { lib
-, python312
 , fetchPypi
 , fetchFromGitHub
+, buildPythonApplication
+, python
+, pythonOlder
+, ludios_wpull
 }:
-with python312.pkgs;
 buildPythonApplication rec {
   pname = "grab-site";
   version = "2.2.7";
@@ -22,7 +24,7 @@ buildPythonApplication rec {
       --replace-fail '"wpull @ https://github.com/ArchiveTeam/ludios_wpull/tarball/master#egg=wpull-3.0.9"' '"wpull"'
   '';
 
-  propagatedBuildInputs = [
+  propagatedBuildInputs = with python.pkgs; [
     click
     ludios_wpull
     manhole
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5d2800a17b67..208a24779e56 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8532,6 +8532,8 @@ with pkgs;
 
   gql = callPackage ../applications/version-management/gql { };
 
+  grab-site = python312Packages.callPackage ../by-name/gr/grab-site/package.nix { };
+
   grafterm = callPackage ../tools/misc/grafterm { };
 
   gradience = callPackage ../applications/misc/gradience { };
