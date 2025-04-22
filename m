From: "Nicolas Pouillard" <nicolas.pouillard@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-annex: 10.20241202 -> 10.20250416
Date: Tue, 22 Apr 2025 15:03:17 +0000
Message-ID: <400866.patch.909772b5bd75@nixpkgs.nixlore.dev>
In-Reply-To: <400866@nixpkgs.nixlore.dev>
References: <400866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400866/commits/909772b5bd75853db6288c48d29b61925fda6980
X-GitHub-Login: np
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix      | 15 +++++++--------
 .../haskell-modules/hackage-packages.nix          | 12 +++++++++++-
 .../patches/git-annex-no-usr-prefix.patch         | 13 -------------
 3 files changed, 18 insertions(+), 22 deletions(-)
 delete mode 100644 pkgs/development/haskell-modules/patches/git-annex-no-usr-prefix.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c3ec333ba589..2367fd358d35 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -495,7 +495,7 @@ self: super:
       name = "git-annex-${super.git-annex.version}-src";
       url = "git://git-annex.branchable.com/";
       rev = "refs/tags/" + super.git-annex.version;
-      sha256 = "0jr4crq52qvnn85qxw077bdpzrgvamm7fmrqn6ygrhlyk1lb9n9x";
+      sha256 = "sha256-jaU8bEOo4X5pgolAIjKtsIha/1bYRhI2d2FAcmCs+YI=";
       # delete android and Android directories which cause issues on
       # darwin (case insensitive directory). Since we don't need them
       # during the build process, we can delete it to prevent a hash
@@ -505,17 +505,16 @@ self: super:
       '';
     };
 
-    patches = drv.patches or [ ] ++ [
-      # Prevent .desktop files from being installed to $out/usr/share.
-      # TODO(@sternenseemann): submit upstreamable patch resolving this
-      # (this should be possible by also taking PREFIX into account).
-      ./patches/git-annex-no-usr-prefix.patch
-    ];
-
     postPatch = ''
       substituteInPlace Makefile \
         --replace-fail 'InstallDesktopFile $(PREFIX)/bin/git-annex' \
                        'InstallDesktopFile git-annex'
+
+      # Prevent .desktop files from being installed to $out/usr/share.
+      # TODO(@sternenseemann): submit upstreamable patch resolving this
+      # (this should be possible by also taking PREFIX into account).
+      substituteInPlace Utility/FreeDesktop.hs \
+        --replace-fail '"/usr/share"' '"/share"'
     '';
   }) super.git-annex;
 
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index bf0d7b5584af..ef6ffaf47ad6 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -267660,6 +267660,7 @@ self: {
       exceptions,
       fdo-notify,
       feed,
+      file-io,
       filepath,
       filepath-bytestring,
       free,
@@ -267685,6 +267686,7 @@ self: {
       network-uri,
       old-locale,
       optparse-applicative,
+      os-string,
       path-pieces,
       persistent,
       persistent-sqlite,
@@ -267735,7 +267737,7 @@ self: {
     }:
     mkDerivation {
       pname = "git-annex";
-      version = "10.20241202";
+      version = "10.20250416";
       sha256 = "10z2mp1yxjbk7ny74w1qvw4f8qc1g2yg4gfr080p9i59xpx1hxg2";
       configureFlags = [
         "-fassistant"
@@ -267744,6 +267746,7 @@ self: {
         "-fdbus"
         "-f-debuglocks"
         "-fmagicmime"
+        "-f-ospath"
         "-fpairing"
         "-fproduction"
         "-ftorrentparser"
@@ -267755,13 +267758,17 @@ self: {
         base
         bytestring
         Cabal
+        data-default
         directory
         exceptions
         filepath
         filepath-bytestring
+        IfElse
         process
+        QuickCheck
         split
         time
+        unix-compat
         utf8-string
       ];
       executableHaskellDepends = [
@@ -267794,6 +267801,7 @@ self: {
         exceptions
         fdo-notify
         feed
+        file-io
         filepath
         filepath-bytestring
         free
@@ -267819,6 +267827,7 @@ self: {
         network-uri
         old-locale
         optparse-applicative
+        os-string
         path-pieces
         persistent
         persistent-sqlite
@@ -267873,6 +267882,7 @@ self: {
       maintainers = [
         lib.maintainers.peti
         lib.maintainers.roosemberth
+        lib.maintainers.np
       ];
     }
   ) { };
diff --git a/pkgs/development/haskell-modules/patches/git-annex-no-usr-prefix.patch b/pkgs/development/haskell-modules/patches/git-annex-no-usr-prefix.patch
deleted file mode 100644
index 03c9368d52fb..000000000000
--- a/pkgs/development/haskell-modules/patches/git-annex-no-usr-prefix.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/Utility/FreeDesktop.hs b/Utility/FreeDesktop.hs
-index 896b89b991..6cbb4f90ae 100644
---- a/Utility/FreeDesktop.hs
-+++ b/Utility/FreeDesktop.hs
-@@ -112,7 +112,7 @@ desktopfile f = f ++ ".desktop"
- 
- {- Directory used for installation of system wide data files.. -}
- systemDataDir :: FilePath
--systemDataDir = "/usr/share"
-+systemDataDir = "/share"
- 
- {- Directory used for installation of system wide config files. -}
- systemConfigDir :: FilePath
