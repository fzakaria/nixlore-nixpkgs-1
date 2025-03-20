From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] git: 2.48.1 -> 2.49.0
Date: Thu, 20 Mar 2025 20:37:47 +0000
Message-ID: <391655.patch.5636ff870a72@nixpkgs.nixlore.dev>
In-Reply-To: <391655@nixpkgs.nixlore.dev>
References: <391655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391655/commits/5636ff870a7214548ebbf9f11102d48be5055e86
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As well as the straightforward version bump, update the src url to
handle release candidate version strings, and fix
git-send-email-honor-PATH.patch to work after the upstream change in
1f010d6bdf (doc: use .adoc extension for AsciiDoc files, 2025-01-20).
---
 pkgs/applications/version-management/git/default.nix     | 9 ++++++---
 .../git/git-send-email-honor-PATH.patch                  | 4 ++--
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index 5d3f672737bb..4e89add0fe8c 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -30,7 +30,7 @@ assert sendEmailSupport -> perlSupport;
 assert svnSupport -> perlSupport;
 
 let
-  version = "2.48.1";
+  version = "2.49.0";
   svn = subversionClient.override { perlBindings = perlSupport; };
   gitwebPerlLibs = with perlPackages; [ CGI HTMLParser CGIFast FCGI FCGIProcManager HTMLTagCloud ];
 in
@@ -42,8 +42,11 @@ stdenv.mkDerivation (finalAttrs: {
   inherit version;
 
   src = fetchurl {
-    url = "https://www.kernel.org/pub/software/scm/git/git-${version}.tar.xz";
-    hash = "sha256-HF1UX13B61HpXSxQ2Y/fiLGja6H6MOmuXVOFxgJPgq0=";
+    url =
+      if lib.strings.hasInfix "-rc" version
+      then "https://www.kernel.org/pub/software/scm/git/testing/git-${builtins.replaceStrings ["-"] ["."] version}.tar.xz"
+      else "https://www.kernel.org/pub/software/scm/git/git-${version}.tar.xz";
+    hash = "sha256-YYGQz1kLfp9sEfkfI7HSZ82Yw6szuFBBbYdY+LWoVig=";
   };
 
   outputs = [ "out" ] ++ lib.optional withManual "doc";
diff --git a/pkgs/applications/version-management/git/git-send-email-honor-PATH.patch b/pkgs/applications/version-management/git/git-send-email-honor-PATH.patch
index c78400847418..ef384a98e0c8 100644
--- a/pkgs/applications/version-management/git/git-send-email-honor-PATH.patch
+++ b/pkgs/applications/version-management/git/git-send-email-honor-PATH.patch
@@ -1,7 +1,7 @@
 diff --git a/Documentation/git-send-email.txt b/Documentation/git-send-email.txt
 index 3db4eab4ba..39bc0e77c9 100644
---- a/Documentation/git-send-email.txt
-+++ b/Documentation/git-send-email.txt
+--- a/Documentation/git-send-email.adoc
++++ b/Documentation/git-send-email.adoc
 @@ -220,9 +220,9 @@ a password is obtained using 'git-credential'.
  --smtp-server=<host>::
  	If set, specifies the outgoing SMTP server to use (e.g.
