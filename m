From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] emacs: handle three arguments correctly for genericBuild
Date: Fri, 19 Jul 2024 14:46:33 +0000
Message-ID: <328453.patch.54d71f7a9c5d@nixpkgs.nixlore.dev>
In-Reply-To: <328453@nixpkgs.nixlore.dev>
References: <328453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328453/commits/54d71f7a9c5dba345297787da987b026f1db0e99
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this patch, if there are nativeBuildInputs,
propagatedUserEnvPkgs or postInstall in the arguments of genericBuild,
they will override the value set by genericBuild.  With this patch
applied, the argument and the value set by genericBuild are merged
instead.
---
 .../editors/emacs/build-support/generic.nix          | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/build-support/generic.nix b/pkgs/applications/editors/emacs/build-support/generic.nix
index bdf1cd4e50f3..7ad77bf2781b 100644
--- a/pkgs/applications/editors/emacs/build-support/generic.nix
+++ b/pkgs/applications/editors/emacs/build-support/generic.nix
@@ -4,7 +4,8 @@
 
 let
   inherit (lib) optionalAttrs getLib;
-  handledArgs = [ "buildInputs" "packageRequires" "meta" ];
+  handledArgs = [ "buildInputs" "packageRequires" "propagatedUserEnvPkgs" "meta" ]
+    ++ lib.optionals (emacs.withNativeCompilation or false) [ "nativeBuildInputs" "postInstall" ];
 
   setupHook = writeText "setup-hook.sh" ''
     source ${./emacs-funcs.sh}
@@ -25,7 +26,10 @@ in
 { pname
 , version
 , buildInputs ? []
+, nativeBuildInputs ? []
 , packageRequires ? []
+, propagatedUserEnvPkgs ? []
+, postInstall ? ""
 , meta ? {}
 , ...
 }@args:
@@ -51,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: ({
 
   buildInputs = [emacs texinfo] ++ packageRequires ++ buildInputs;
   propagatedBuildInputs = packageRequires;
-  propagatedUserEnvPkgs = packageRequires;
+  propagatedUserEnvPkgs = packageRequires ++ propagatedUserEnvPkgs;
 
   inherit setupHook;
 
@@ -69,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: ({
 
   LIBRARY_PATH = "${getLib stdenv.cc.libc}/lib";
 
-  nativeBuildInputs = [ gcc ];
+  nativeBuildInputs = [ gcc ] ++ nativeBuildInputs;
 
   addEmacsNativeLoadPath = true;
 
@@ -84,7 +88,7 @@ stdenv.mkDerivation (finalAttrs: ({
     find $out/share/emacs -type f -name '*.el' -print0 \
       | xargs -0 -I {} -n 1 -P $NIX_BUILD_CORES sh -c \
           "emacs --batch --eval '(setq large-file-warning-threshold nil)' -f batch-native-compile {} || true"
-  '';
+  '' + postInstall;
 }
 
 // removeAttrs args handledArgs))
