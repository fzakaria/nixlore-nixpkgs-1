From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] git: 2.49.0 -> 2.50.0
Date: Tue, 08 Jul 2025 22:41:17 +0000
Message-ID: <423646.patch.ab8f7a0181ac@nixpkgs.nixlore.dev>
In-Reply-To: <423646@nixpkgs.nixlore.dev>
References: <423646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423646/commits/ab8f7a0181ac15938a44b581c7bd61740126174e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also removes adding one of the Bash Git completion scripts in the
postInstall phase, as it's now set up automatically by the upstream
installer.

Release notes: https://git.kernel.org/pub/scm/git/git.git/tree/Documentation/RelNotes/2.50.0.adoc?id=f1ca98f609f9a730b9accf24e5558a10a0b41b6c

(cherry picked from commit c3001863cb78a31f698a9f9446f044507e6e7580)
---
 pkgs/applications/version-management/git/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index 4064b1a29c8f..b1e74aa96b58 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -60,7 +60,7 @@ assert sendEmailSupport -> perlSupport;
 assert svnSupport -> perlSupport;
 
 let
-  version = "2.49.0";
+  version = "2.50.0";
   svn = subversionClient.override { perlBindings = perlSupport; };
   gitwebPerlLibs = with perlPackages; [
     CGI
@@ -89,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
         }.tar.xz"
       else
         "https://www.kernel.org/pub/software/scm/git/git-${version}.tar.xz";
-    hash = "sha256-YYGQz1kLfp9sEfkfI7HSZ82Yw6szuFBBbYdY+LWoVig=";
+    hash = "sha256-3/PAAOQArOOmO4pvizt2uI7P3/1FBKBKukJINyzewEU=";
   };
 
   outputs = [ "out" ] ++ lib.optional withManual "doc";
@@ -303,7 +303,6 @@ stdenv.mkDerivation (finalAttrs: {
       mkdir -p $out/share/git
       cp -a contrib $out/share/git/
       mkdir -p $out/share/bash-completion/completions
-      ln -s $out/share/git/contrib/completion/git-completion.bash $out/share/bash-completion/completions/git
       ln -s $out/share/git/contrib/completion/git-prompt.sh $out/share/bash-completion/completions/
       # only readme, developed in another repo
       rm -r contrib/hooks/multimail
