From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Revert "dpkg: switch to debian salsa mirror"
Date: Thu, 02 Jan 2025 13:57:13 +0000
Message-ID: <370245.patch.163d98807370@nixpkgs.nixlore.dev>
In-Reply-To: <370245@nixpkgs.nixlore.dev>
References: <370245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370245/commits/163d98807370e842a6b9d74e5bcd014a87ceb2a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 2fcc605cc300340eb38ff8d6d210a6d42ecd59ee.
No need for mirror change as the issue of not being able to build on darwin lies in the source itself. See https://github.com/NixOS/nixpkgs/pull/370245#discussion_r2126471012
---
 pkgs/by-name/dp/dpkg/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/dp/dpkg/package.nix b/pkgs/by-name/dp/dpkg/package.nix
index 5e04cc5859bf..1fee4c141631 100644
--- a/pkgs/by-name/dp/dpkg/package.nix
+++ b/pkgs/by-name/dp/dpkg/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitLab,
+  fetchgit,
   perl,
   gnutar,
   zlib,
@@ -21,12 +21,10 @@ stdenv.mkDerivation rec {
   pname = "dpkg";
   version = "1.22.19";
 
-  src = fetchFromGitLab {
-    domain = "salsa.debian.org";
-    owner = "dpkg-team";
-    repo = "dpkg";
-    tag = version;
-    hash = "sha256-h6leMVVveVvjc/QWFTU0gjVJBwf0j1WovwM14Ih7+dI=";
+  src = fetchgit {
+    url = "https://git.launchpad.net/ubuntu/+source/dpkg";
+    rev = "applied/${version}";
+    hash = "sha256-lSuq5VqBj5yKusZaT50sOf82/wd2FeS4g2ILaZT0HPM=";
   };
 
   configureFlags = [
