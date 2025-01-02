From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] dpkg: switch to debian salsa mirror
Date: Thu, 02 Jan 2025 13:57:12 +0000
Message-ID: <370245.patch.2fcc605cc300@nixpkgs.nixlore.dev>
In-Reply-To: <370245@nixpkgs.nixlore.dev>
References: <370245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370245/commits/2fcc605cc300340eb38ff8d6d210a6d42ecd59ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

launchpad source has reproducibility issue in darwin

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 pkgs/by-name/dp/dpkg/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/dp/dpkg/package.nix b/pkgs/by-name/dp/dpkg/package.nix
index 1fee4c141631..5e04cc5859bf 100644
--- a/pkgs/by-name/dp/dpkg/package.nix
+++ b/pkgs/by-name/dp/dpkg/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchgit,
+  fetchFromGitLab,
   perl,
   gnutar,
   zlib,
@@ -21,10 +21,12 @@ stdenv.mkDerivation rec {
   pname = "dpkg";
   version = "1.22.19";
 
-  src = fetchgit {
-    url = "https://git.launchpad.net/ubuntu/+source/dpkg";
-    rev = "applied/${version}";
-    hash = "sha256-lSuq5VqBj5yKusZaT50sOf82/wd2FeS4g2ILaZT0HPM=";
+  src = fetchFromGitLab {
+    domain = "salsa.debian.org";
+    owner = "dpkg-team";
+    repo = "dpkg";
+    tag = version;
+    hash = "sha256-h6leMVVveVvjc/QWFTU0gjVJBwf0j1WovwM14Ih7+dI=";
   };
 
   configureFlags = [
