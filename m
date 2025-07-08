From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git, gitFull: 2.49.0 -> 2.50.1
Date: Tue, 08 Jul 2025 20:23:48 +0000
Message-ID: <423603.patch.71b3fc11a9ae@nixpkgs.nixlore.dev>
In-Reply-To: <423603@nixpkgs.nixlore.dev>
References: <423603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423603/commits/71b3fc11a9aede2a25b340c4f1f28c80361a318e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not gitMinimal for now, because rebuilds.
https://github.blog/open-source/git/git-security-vulnerabilities-announced-6/
---
 .../version-management/git/default.nix        | 21 ++++++++++++-------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index 962b8955c2ee..509fb126160f 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -60,7 +60,7 @@ assert sendEmailSupport -> perlSupport;
 assert svnSupport -> perlSupport;
 
 let
-  version = "2.49.0";
+  version = if isMinimal then "2.49.0" else "2.50.1";
   svn = subversionClient.override { perlBindings = perlSupport; };
   gitwebPerlLibs = with perlPackages; [
     CGI
@@ -70,15 +70,12 @@ let
     FCGIProcManager
     HTMLTagCloud
   ];
+  isMinimal =
+    !svnSupport && !guiSupport && !sendEmailSupport && !withManual && !pythonSupport && !withpcre2;
 in
 
 stdenv.mkDerivation (finalAttrs: {
-  pname =
-    "git"
-    + lib.optionalString svnSupport "-with-svn"
-    + lib.optionalString (
-      !svnSupport && !guiSupport && !sendEmailSupport && !withManual && !pythonSupport && !withpcre2
-    ) "-minimal";
+  pname = "git" + lib.optionalString svnSupport "-with-svn" + lib.optionalString isMinimal "-minimal";
   inherit version;
 
   src = fetchurl {
@@ -89,7 +86,11 @@ stdenv.mkDerivation (finalAttrs: {
         }.tar.xz"
       else
         "https://www.kernel.org/pub/software/scm/git/git-${version}.tar.xz";
-    hash = "sha256-YYGQz1kLfp9sEfkfI7HSZ82Yw6szuFBBbYdY+LWoVig=";
+    hash =
+      if isMinimal then
+        "sha256-YYGQz1kLfp9sEfkfI7HSZ82Yw6szuFBBbYdY+LWoVig="
+      else
+        "sha256-fj5sNt7L2PHu3RTULbZnS+A2ccIgSGS++ipBdWxcj8Q=";
   };
 
   outputs = [ "out" ] ++ lib.optional withManual "doc";
@@ -303,7 +304,11 @@ stdenv.mkDerivation (finalAttrs: {
       mkdir -p $out/share/git
       cp -a contrib $out/share/git/
       mkdir -p $out/share/bash-completion/completions
+    ''
+    + lib.optionalString isMinimal ''
       ln -s $out/share/git/contrib/completion/git-completion.bash $out/share/bash-completion/completions/git
+    ''
+    + ''
       ln -s $out/share/git/contrib/completion/git-prompt.sh $out/share/bash-completion/completions/
       # only readme, developed in another repo
       rm -r contrib/hooks/multimail
