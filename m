From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] html2text: 2.2.3 -> 2.3.0
Date: Sun, 29 Jun 2025 10:42:09 +0000
Message-ID: <420957.patch.f779a712c241@nixpkgs.nixlore.dev>
In-Reply-To: <420957@nixpkgs.nixlore.dev>
References: <420957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420957/commits/f779a712c2416be14838db1188071616ac0362f8
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/html2text/gettext-0.25.patch | 4 ++--
 pkgs/by-name/ht/html2text/package.nix        | 8 ++++++--
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ht/html2text/gettext-0.25.patch b/pkgs/by-name/ht/html2text/gettext-0.25.patch
index e0cbf73095a3..ebc2aa9a0188 100644
--- a/pkgs/by-name/ht/html2text/gettext-0.25.patch
+++ b/pkgs/by-name/ht/html2text/gettext-0.25.patch
@@ -12,13 +12,13 @@ index af28077..e746147 100644
  
  bin_PROGRAMS = html2text
 diff --git a/configure.ac b/configure.ac
-index af3ce8e..a80d1fd 100644
+index 999c6fe..30c2536 100644
 --- a/configure.ac
 +++ b/configure.ac
 @@ -15,8 +15,11 @@
  
  AC_PREREQ([2.71])
- AC_INIT([html2text], [2.2.3], [BUG-REPORT-ADDRESS])
+ AC_INIT([html2text], [2.3.0], [BUG-REPORT-ADDRESS])
 +AC_CONFIG_MACRO_DIRS([m4])
  AM_INIT_AUTOMAKE
  AM_MAINTAINER_MODE([disable])
diff --git a/pkgs/by-name/ht/html2text/package.nix b/pkgs/by-name/ht/html2text/package.nix
index f4aa4e61ee84..80969c8e34a4 100644
--- a/pkgs/by-name/ht/html2text/package.nix
+++ b/pkgs/by-name/ht/html2text/package.nix
@@ -2,24 +2,28 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  autoconf-archive,
   autoreconfHook,
+  bison,
   gettext,
   libiconv,
 }:
 
 stdenv.mkDerivation rec {
   pname = "html2text";
-  version = "2.2.3";
+  version = "2.3.0";
 
   src = fetchFromGitLab {
     owner = "grobian";
     repo = "html2text";
     rev = "v${version}";
-    hash = "sha256-7Ch51nJ5BeRqs4PEIPnjCGk+Nm2ydgJQCtkcpihXun8=";
+    hash = "sha256-e/KWyc7lOdWhtFC7ZAD7sYgCsO3JzGkLUThVI7edqIQ=";
   };
 
   nativeBuildInputs = [
+    autoconf-archive
     autoreconfHook
+    bison
     gettext
   ];
 
