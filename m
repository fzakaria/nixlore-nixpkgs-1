From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valgrind: fix build on armv7l-linux
Date: Sun, 03 Nov 2024 14:59:13 +0000
Message-ID: <353408.patch.9cdde0bb6d5d@nixpkgs.nixlore.dev>
In-Reply-To: <353408@nixpkgs.nixlore.dev>
References: <353408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353408/commits/9cdde0bb6d5d44357a9a99a761e53478f59d2aea
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/analysis/valgrind/default.nix       | 19 +++++--------------
 1 file changed, 5 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/tools/analysis/valgrind/default.nix b/pkgs/development/tools/analysis/valgrind/default.nix
index c54fb7bfeeab..95bb2b86c913 100644
--- a/pkgs/development/tools/analysis/valgrind/default.nix
+++ b/pkgs/development/tools/analysis/valgrind/default.nix
@@ -27,20 +27,11 @@ stdenv.mkDerivation rec {
       sha256 = "Za+7K93pgnuEUQ+jDItEzWlN0izhbynX2crSOXBBY/I=";
     })
     # Fix build on armv7l.
-    # https://bugs.kde.org/show_bug.cgi?id=454346
-    #   Applied on 3.22.0. Does not apply on 3.23.0.
-    #(fetchpatch {
-    #  url = "https://bugsfiles.kde.org/attachment.cgi?id=149172";
-    #  sha256 = "sha256-4MASLsEK8wcshboR4YOc6mIt7AvAgDPvqIZyHqlvTEs=";
-    #})
-    #(fetchpatch {
-    #  url = "https://bugsfiles.kde.org/attachment.cgi?id=149173";
-    #  sha256 = "sha256-jX9hD4utWRebbXMJYZ5mu9jecvdrNP05E5J+PnKRTyQ=";
-    #})
-    #(fetchpatch {
-    #  url = "https://bugsfiles.kde.org/attachment.cgi?id=149174";
-    #  sha256 = "sha256-f1YIFIhWhXYVw3/UNEWewDak2mvbAd3aGzK4B+wTlys=";
-    #})
+    # see also https://bugs.kde.org/show_bug.cgi?id=454346
+    (fetchpatch {
+      url = "https://git.yoctoproject.org/poky/plain/meta/recipes-devtools/valgrind/valgrind/use-appropriate-march-mcpu-mfpu-for-ARM-test-apps.patch?id=b7a9250590a16f1bdc8c7b563da428df814d4292";
+      sha256 = "sha256-sBZzn98Sf/ETFv8ubivgA6Y6fBNcyR8beB3ICDAyAH0=";
+    })
   ];
 
   outputs = [ "out" "dev" "man" "doc" ];
