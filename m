From: "Vincent Ambo" <mail@tazj.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] eaglemode: add runtime deps for file archives
Date: Tue, 27 Aug 2024 13:41:22 +0000
Message-ID: <337714.patch.7deeda43f924@nixpkgs.nixlore.dev>
In-Reply-To: <337714@nixpkgs.nixlore.dev>
References: <337714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337714/commits/7deeda43f924ad644fae1f33e6f234ff2d9c7410
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds runtime dependencies needed for zooming into various archive formats, as
per the documentation:

https://eaglemode.sourceforge.net/SystemRequirements.html

Additionally, users can now override extraRuntimeDeps to add additional things
that should be available to Eagle Mode at runtime. It supports some exotic
things we don't want to always drag in.
---
 pkgs/applications/misc/eaglemode/default.nix | 25 ++++++++++++++++----
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/eaglemode/default.nix b/pkgs/applications/misc/eaglemode/default.nix
index c081cac6e4db..17de44cc027e 100644
--- a/pkgs/applications/misc/eaglemode/default.nix
+++ b/pkgs/applications/misc/eaglemode/default.nix
@@ -24,6 +24,12 @@
   copyDesktopItems,
   directoryListingUpdater,
   htmldoc,
+  binutils,
+  gzip,
+  p7zip,
+  xz,
+  zip,
+  extraRuntimeDeps ? [ ],
 }:
 
 stdenv.mkDerivation rec {
@@ -81,10 +87,21 @@ stdenv.mkDerivation rec {
 
   installPhase =
     let
-      runtimeDeps = lib.makeBinPath [
-        ghostscript # renders the manual
-        htmldoc # renders HTML files in file browser
-      ];
+      runtimeDeps = lib.makeBinPath (
+        [
+          ghostscript # renders the manual
+          htmldoc # renders HTML files in file browser
+          perl # various display scripts use Perl
+
+          # archive formats in the file browser:
+          binutils
+          gzip
+          p7zip
+          xz
+          zip
+        ]
+        ++ extraRuntimeDeps
+      );
     in
     ''
       runHook preInstall
