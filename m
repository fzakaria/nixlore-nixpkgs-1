From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] frozen-bubble: move to by-name
Date: Sun, 03 Nov 2024 07:53:33 +0000
Message-ID: <353296.patch.383b40510c54@nixpkgs.nixlore.dev>
In-Reply-To: <353296@nixpkgs.nixlore.dev>
References: <353296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353296/commits/383b40510c54c8bc9dcf0735121224acc7d9d385
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fr/frozen-bubble/fix-compilation.patch    | 33 +++++++++++++++++
 pkgs/by-name/fr/frozen-bubble/package.nix     | 37 +++++++++++++++++++
 pkgs/games/frozen-bubble/default.nix          | 37 -------------------
 .../games/frozen-bubble/fix-compilation.patch | 33 -----------------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 70 insertions(+), 72 deletions(-)
 create mode 100644 pkgs/by-name/fr/frozen-bubble/fix-compilation.patch
 create mode 100644 pkgs/by-name/fr/frozen-bubble/package.nix
 delete mode 100644 pkgs/games/frozen-bubble/default.nix
 delete mode 100644 pkgs/games/frozen-bubble/fix-compilation.patch

diff --git a/pkgs/by-name/fr/frozen-bubble/fix-compilation.patch b/pkgs/by-name/fr/frozen-bubble/fix-compilation.patch
new file mode 100644
index 000000000000..e87dd0668dc2
--- /dev/null
+++ b/pkgs/by-name/fr/frozen-bubble/fix-compilation.patch
@@ -0,0 +1,33 @@
+diff --git a/Build.PL b/Build.PL
+index b029d1e..8737395 100644
+--- a/Build.PL
++++ b/Build.PL
+@@ -16,13 +16,14 @@ use Games::FrozenBubble;
+ my $prefix = Alien::SDL->config('prefix');
+ my $cflags = '-I'
+   . File::Spec->catfile( $prefix, 'include' )
++  . ' ' . `pkg-config --cflags SDL_mixer`
+   ;
+ $cflags .= ' -fnested-functions' if $^O =~ /darwin/;
+ ###!!! this looks strange, you perhaps meant "$cflags .= ..."
+ ###!!! I intended Alien::SDL to add -I$prefix/include automatically, please tell me when it does not work (kmx)
+ my $devnull = File::Spec->devnull();
+ my @cflags =  ExtUtils::CBuilder->new->split_like_shell( $cflags );
+-my @linkers = ( ExtUtils::CBuilder->new->split_like_shell( Alien::SDL->config('libs', '-lSDL_mixer', '-lSDL_Pango') ) );
++my @linkers = ( ExtUtils::CBuilder->new->split_like_shell( Alien::SDL->config('libs', '-lSDL_Pango',`pkg-config --libs SDL_mixer`) ) );
+ push @linkers, '-liconv'
+   if $^O =~ /win/i;    ###!!! really only Win needs this? ; BEWARE this matches also 'darwin', 'cygwin'!!!!
+ 
+diff --git a/inc/My/Builder.pm b/inc/My/Builder.pm
+index 2ebaf91..c420b9a 100644
+--- a/inc/My/Builder.pm
++++ b/inc/My/Builder.pm
+@@ -123,7 +123,7 @@ sub ACTION_server {
+             push @ofiles, $cbuilder->compile(
+                 source               => catfile($server_directory, $cfile),
+                 extra_compiler_flags => [
+-                    qw(-g -Wall -Werror -pipe), # verbatim from Makefile
++                    qw(-g -pipe), # verbatim from Makefile
+                     '-I' . $server_directory, # does not seem to be necessary
+                     $cbuilder->split_like_shell(`pkg-config glib-2.0 --cflags`),
+                     $cbuilder->split_like_shell(`pkg-config glib-2.0 --libs`),
diff --git a/pkgs/by-name/fr/frozen-bubble/package.nix b/pkgs/by-name/fr/frozen-bubble/package.nix
new file mode 100644
index 000000000000..72d0be794449
--- /dev/null
+++ b/pkgs/by-name/fr/frozen-bubble/package.nix
@@ -0,0 +1,37 @@
+{ lib, fetchurl, perlPackages, pkg-config, SDL, SDL_mixer, SDL_Pango, glib
+, copyDesktopItems, makeDesktopItem
+}:
+perlPackages.buildPerlModule {
+  pname = "frozen-bubble";
+  version = "2.212";
+
+  src = fetchurl {
+    url = "mirror://cpan/authors/id/K/KT/KTHAKORE/Games-FrozenBubble-2.212.tar.gz";
+    sha256 = "721e04ff69c5233060656bfbf4002aa1aeadd96c95351f0c57bb85b6da35a305";
+  };
+  patches = [ ./fix-compilation.patch ];
+
+  nativeBuildInputs = [ copyDesktopItems pkg-config ];
+
+  buildInputs =  [ glib SDL SDL_mixer SDL_Pango perlPackages.SDL perlPackages.FileSlurp ];
+  propagatedBuildInputs = with perlPackages; [ AlienSDL CompressBzip2 FileShareDir FileWhich IPCSystemSimple LocaleMaketextLexicon ];
+
+  perlPreHook = "export LD=$CC";
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "frozen-bubble";
+      exec = "frozen-bubble";
+      desktopName = "Frozen Bubble";
+      genericName = "Frozen Bubble";
+      comment = "Arcade/reflex colour matching game";
+      categories = [ "Game" ];
+    })
+  ];
+
+  meta = {
+    description = "Puzzle with Bubbles";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ puckipedia ];
+  };
+}
diff --git a/pkgs/games/frozen-bubble/default.nix b/pkgs/games/frozen-bubble/default.nix
deleted file mode 100644
index 72d0be794449..000000000000
--- a/pkgs/games/frozen-bubble/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib, fetchurl, perlPackages, pkg-config, SDL, SDL_mixer, SDL_Pango, glib
-, copyDesktopItems, makeDesktopItem
-}:
-perlPackages.buildPerlModule {
-  pname = "frozen-bubble";
-  version = "2.212";
-
-  src = fetchurl {
-    url = "mirror://cpan/authors/id/K/KT/KTHAKORE/Games-FrozenBubble-2.212.tar.gz";
-    sha256 = "721e04ff69c5233060656bfbf4002aa1aeadd96c95351f0c57bb85b6da35a305";
-  };
-  patches = [ ./fix-compilation.patch ];
-
-  nativeBuildInputs = [ copyDesktopItems pkg-config ];
-
-  buildInputs =  [ glib SDL SDL_mixer SDL_Pango perlPackages.SDL perlPackages.FileSlurp ];
-  propagatedBuildInputs = with perlPackages; [ AlienSDL CompressBzip2 FileShareDir FileWhich IPCSystemSimple LocaleMaketextLexicon ];
-
-  perlPreHook = "export LD=$CC";
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "frozen-bubble";
-      exec = "frozen-bubble";
-      desktopName = "Frozen Bubble";
-      genericName = "Frozen Bubble";
-      comment = "Arcade/reflex colour matching game";
-      categories = [ "Game" ];
-    })
-  ];
-
-  meta = {
-    description = "Puzzle with Bubbles";
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ puckipedia ];
-  };
-}
diff --git a/pkgs/games/frozen-bubble/fix-compilation.patch b/pkgs/games/frozen-bubble/fix-compilation.patch
deleted file mode 100644
index e87dd0668dc2..000000000000
--- a/pkgs/games/frozen-bubble/fix-compilation.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-diff --git a/Build.PL b/Build.PL
-index b029d1e..8737395 100644
---- a/Build.PL
-+++ b/Build.PL
-@@ -16,13 +16,14 @@ use Games::FrozenBubble;
- my $prefix = Alien::SDL->config('prefix');
- my $cflags = '-I'
-   . File::Spec->catfile( $prefix, 'include' )
-+  . ' ' . `pkg-config --cflags SDL_mixer`
-   ;
- $cflags .= ' -fnested-functions' if $^O =~ /darwin/;
- ###!!! this looks strange, you perhaps meant "$cflags .= ..."
- ###!!! I intended Alien::SDL to add -I$prefix/include automatically, please tell me when it does not work (kmx)
- my $devnull = File::Spec->devnull();
- my @cflags =  ExtUtils::CBuilder->new->split_like_shell( $cflags );
--my @linkers = ( ExtUtils::CBuilder->new->split_like_shell( Alien::SDL->config('libs', '-lSDL_mixer', '-lSDL_Pango') ) );
-+my @linkers = ( ExtUtils::CBuilder->new->split_like_shell( Alien::SDL->config('libs', '-lSDL_Pango',`pkg-config --libs SDL_mixer`) ) );
- push @linkers, '-liconv'
-   if $^O =~ /win/i;    ###!!! really only Win needs this? ; BEWARE this matches also 'darwin', 'cygwin'!!!!
- 
-diff --git a/inc/My/Builder.pm b/inc/My/Builder.pm
-index 2ebaf91..c420b9a 100644
---- a/inc/My/Builder.pm
-+++ b/inc/My/Builder.pm
-@@ -123,7 +123,7 @@ sub ACTION_server {
-             push @ofiles, $cbuilder->compile(
-                 source               => catfile($server_directory, $cfile),
-                 extra_compiler_flags => [
--                    qw(-g -Wall -Werror -pipe), # verbatim from Makefile
-+                    qw(-g -pipe), # verbatim from Makefile
-                     '-I' . $server_directory, # does not seem to be necessary
-                     $cbuilder->split_like_shell(`pkg-config glib-2.0 --cflags`),
-                     $cbuilder->split_like_shell(`pkg-config glib-2.0 --libs`),
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 097233e66afa..5c951abffbf0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34431,8 +34431,6 @@ with pkgs;
 
   frogatto = callPackage ../games/frogatto { };
 
-  frozen-bubble = callPackage ../games/frozen-bubble { };
-
   fsg = callPackage ../games/fsg { };
 
   gambit-chess = callPackage ../games/gambit { };
