From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: 2.44.0 -> 2.45.0
Date: Wed, 01 May 2024 06:55:22 +0000
Message-ID: <308186.patch.256b3c4acf65@nixpkgs.nixlore.dev>
In-Reply-To: <308186@nixpkgs.nixlore.dev>
References: <308186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308186/commits/256b3c4acf6548eb56093078438dba062dce62ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/git/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index 8f57c97230fb..933aad122fc4 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -29,7 +29,7 @@ assert sendEmailSupport -> perlSupport;
 assert svnSupport -> perlSupport;
 
 let
-  version = "2.44.0";
+  version = "2.45.0";
   svn = subversionClient.override { perlBindings = perlSupport; };
   gitwebPerlLibs = with perlPackages; [ CGI HTMLParser CGIFast FCGI FCGIProcManager HTMLTagCloud ];
 in
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://www.kernel.org/pub/software/scm/git/git-${version}.tar.xz";
-    hash = "sha256-41hzjctbXqNAzpAKABXAOuhugE5/9k5HqkYx3e5oHeM=";
+    hash = "sha256-CqwgC9BkduffH/Am6xI8aCe8EP5p0oI7S/Lr6+WVNCk=";
   };
 
   outputs = [ "out" ] ++ lib.optional withManual "doc";
@@ -318,7 +318,7 @@ stdenv.mkDerivation (finalAttrs: {
     disable_test t0001-init 'shared overrides system'
     disable_test t0001-init 'init honors global core.sharedRepository'
     disable_test t1301-shared-repo
-    # /build/git-2.44.0/contrib/completion/git-completion.bash: line 452: compgen: command not found
+    # /build/git-2.45.0/contrib/completion/git-completion.bash: line 452: compgen: command not found
     disable_test t9902-completion
 
     # Our patched gettext never fallbacks
