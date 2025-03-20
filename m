From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] git: use make flags for all make calls
Date: Thu, 20 Mar 2025 20:37:45 +0000
Message-ID: <391655.patch.571d38332f17@nixpkgs.nixlore.dev>
In-Reply-To: <391655@nixpkgs.nixlore.dev>
References: <391655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391655/commits/571d38332f17caf2d7e00de4037233e09ccdf223
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rather than have the default stdenv builder call `make` with one set of
flags, then call `make` with a variety of other flags in the postBuild
and postInstall phases, build the same list of flags as the stdenv build
script, then use that flag list as an argument to calls to make.

This means the flags are more consistent across all calls.  In
particular, that means the documentation build doesn't fail because it
doesn't have PERL_PATH set when building Git v2.49.0-rc0.  It also means
more build steps are run using as many cores as are available for the
main build stages, and the install stages control their parallelism with
consistent use of the `enableParallelInstalling` flag (which is now also
enabled).
---
 .../version-management/git/default.nix        | 39 +++++++++++++++----
 1 file changed, 31 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index c2a2780cd2a2..5d3f672737bb 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -52,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
   hardeningDisable = [ "format" ];
 
   enableParallelBuilding = true;
+  enableParallelInstalling = true;
 
   patches = [
     ./docbook2texi.patch
@@ -129,19 +130,30 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
 
-  postBuild = lib.optionalString withManual ''
+  postBuild = ''
+    # Set up the flags array for make in the same way as for the main build
+    # phase from stdenv.
+    local flagsArray=(
+        ''${enableParallelBuilding:+-j''${NIX_BUILD_CORES}}
+        SHELL="$SHELL"
+    )
+    concatTo flagsArray makeFlags makeFlagsArray buildFlags buildFlagsArray
+    echoCmd 'build flags' "''${flagsArray[@]}"
+  '' + lib.optionalString withManual ''
     # Need to build the main Git documentation before building the
     # contrib/subtree documentation, as the latter depends on the
     # asciidoc.conf file created by the former.
-    make -C Documentation
+    make -C Documentation "''${flagsArray[@]}"
   '' + ''
-    make -C contrib/subtree all ${lib.optionalString withManual "doc"}
+    make -C contrib/subtree "''${flagsArray[@]}" all ${lib.optionalString withManual "doc"}
   '' + lib.optionalString perlSupport ''
-    make -C contrib/diff-highlight
+    make -C contrib/diff-highlight "''${flagsArray[@]}"
   '' + lib.optionalString osxkeychainSupport ''
-    make -C contrib/credential/osxkeychain
+    make -C contrib/credential/osxkeychain "''${flagsArray[@]}"
   '' + lib.optionalString withLibsecret ''
-    make -C contrib/credential/libsecret
+    make -C contrib/credential/libsecret "''${flagsArray[@]}"
+  '' + ''
+    unset flagsArray
   '';
 
 
@@ -168,8 +180,17 @@ stdenv.mkDerivation (finalAttrs: {
         unlink $1 || true
       }
 
+      # Set up the flags array for make in the same way as for the main install
+      # phase from stdenv.
+      local flagsArray=(
+          ''${enableParallelInstalling:+-j''${NIX_BUILD_CORES}}
+          SHELL="$SHELL"
+      )
+      concatTo flagsArray makeFlags makeFlagsArray installFlags installFlagsArray
+      echoCmd 'install flags' "''${flagsArray[@]}"
+
       # Install git-subtree.
-      make -C contrib/subtree install ${lib.optionalString withManual "install-doc"}
+      make -C contrib/subtree "''${flagsArray[@]}" install ${lib.optionalString withManual "install-doc"}
       rm -rf contrib/subtree
 
       # Install contrib stuff.
@@ -260,7 +281,7 @@ stdenv.mkDerivation (finalAttrs: {
 
    + lib.optionalString withManual ''
        # Install man pages
-       make -j $NIX_BUILD_CORES PERL_PATH="${buildPackages.perl}/bin/perl" cmd-list.made install install-html \
+       make "''${flagsArray[@]}" cmd-list.made install install-html \
          -C Documentation
      ''
 
@@ -286,6 +307,8 @@ stdenv.mkDerivation (finalAttrs: {
     [credential]
       helper = osxkeychain
     EOF
+  '' + ''
+    unset flagsArray
   '';
 
 
