From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] treewide: use unrar license where applicable
Date: Tue, 10 Sep 2024 23:08:14 +0000
Message-ID: <341115.patch.a11de247318a@nixpkgs.nixlore.dev>
In-Reply-To: <341115@nixpkgs.nixlore.dev>
References: <341115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341115/commits/a11de247318a8f79b1b4ea82ecf40d11f551f850
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix                           | 4 ++--
 pkgs/applications/kde/ark/default.nix      | 2 +-
 pkgs/applications/misc/calibre/default.nix | 2 +-
 pkgs/by-name/un/unrar/package.nix          | 2 +-
 pkgs/tools/archivers/7zz/default.nix       | 2 +-
 pkgs/tools/archivers/p7zip/default.nix     | 3 +--
 6 files changed, 7 insertions(+), 8 deletions(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 19f0e2bd2773..f96c8189428e 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -1252,9 +1252,9 @@ lib.mapAttrs mkLicense ({
 
   unrar = {
     fullName = "UnRAR - free utility for RAR archives: License for use and distribution of FREEWARE version";
-    url = "https://www.rarlab.com/rar/unrarsrc-7.0.9.tar.gz";
+    # also contained the in the source of the unrar package
+    url = "https://fedoraproject.org/wiki/Licensing:Unrar";
     free = false;
-    redistributable = true;
   };
 
   upl = {
diff --git a/pkgs/applications/kde/ark/default.nix b/pkgs/applications/kde/ark/default.nix
index 815bee892d6d..e91640e292b2 100644
--- a/pkgs/applications/kde/ark/default.nix
+++ b/pkgs/applications/kde/ark/default.nix
@@ -32,7 +32,7 @@ mkDerivation {
     homepage = "https://apps.kde.org/ark/";
     description = "Graphical file compression/decompression utility";
     mainProgram = "ark";
-    license = with licenses; [ gpl2 lgpl3 ] ++ optional unfreeEnableUnrar unfree;
+    license = with licenses; [ gpl2 lgpl3 ] ++ optional unfreeEnableUnrar unrar;
     maintainers = [ maintainers.ttuegel ];
   };
 }
diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
index 10bbeefd03f1..036e7449a5bb 100644
--- a/pkgs/applications/misc/calibre/default.nix
+++ b/pkgs/applications/misc/calibre/default.nix
@@ -220,7 +220,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     changelog = "https://github.com/kovidgoyal/calibre/releases/tag/v${finalAttrs.version}";
     license = if unrarSupport
-              then lib.licenses.unfreeRedistributable
+              then lib.licenses.unrar
               else lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ pSub ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/un/unrar/package.nix b/pkgs/by-name/un/unrar/package.nix
index 6a71c63d9e2d..4957c2d0b801 100644
--- a/pkgs/by-name/un/unrar/package.nix
+++ b/pkgs/by-name/un/unrar/package.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = with lib; {
     description = "Utility for RAR archives";
     homepage = "https://www.rarlab.com/";
-    license = licenses.unfreeRedistributable;
+    license = licenses.unrar;
     mainProgram = "unrar";
     maintainers = with maintainers; [ wegank ];
     platforms = platforms.all;
diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
index 74746fa5f1f3..6f5d1ac3af42 100644
--- a/pkgs/tools/archivers/7zz/default.nix
+++ b/pkgs/tools/archivers/7zz/default.nix
@@ -119,7 +119,7 @@ stdenv.mkDerivation (finalAttrs: {
       [ lgpl2Plus /* and */ bsd3 ] ++
       # and CPP/7zip/Compress/Rar* are unfree with the unRAR license restriction
       # the unRAR compression code is disabled by default
-      lib.optionals enableUnfree [ unfree ];
+      lib.optionals enableUnfree [ unrar ];
     maintainers = with lib.maintainers; [ anna328p jk peterhoeg ];
     platforms = with lib.platforms; unix ++ windows;
     mainProgram = "7zz";
diff --git a/pkgs/tools/archivers/p7zip/default.nix b/pkgs/tools/archivers/p7zip/default.nix
index 3ced84bed025..3c0462c1bfcd 100644
--- a/pkgs/tools/archivers/p7zip/default.nix
+++ b/pkgs/tools/archivers/p7zip/default.nix
@@ -67,8 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
       # CPP/7zip/Compress/LzfseDecoder.cpp is bsd3
       [ lgpl2Plus /* and */ bsd3 ] ++
       # and CPP/7zip/Compress/Rar* are unfree with the unRAR license restriction
-      # the unRAR compression code is disabled by default
-      lib.optionals enableUnfree [ unfree ];
+      lib.optionals enableUnfree [ unrar ];
     maintainers = with maintainers; [ raskin jk ];
     platforms = platforms.unix;
     mainProgram = "7z";
