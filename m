From: "WGrav" <63617338+WGrav01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] git-blame-someone-else: Apply suggestions from code review
Date: Sun, 13 Oct 2024 02:36:52 +0000
Message-ID: <348184.patch.c5081831ec63@nixpkgs.nixlore.dev>
In-Reply-To: <348184@nixpkgs.nixlore.dev>
References: <348184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348184/commits/c5081831ec630da28f41fef18eba65511511aee2
X-GitHub-Login: WGrav01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Donovan Glover <donovan@dglover.co>
---
 maintainers/maintainer-list.nix                    |  1 +
 pkgs/by-name/gi/git-blame-someone-else/package.nix | 12 +++++-------
 2 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 679ebb07dd00..2d930ba458a3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -24828,6 +24828,7 @@
     github = "wgrav01";
     githubId = 63617338;
     email = "wgrav01@protonmail.com";
+  };
   wfdewith = {
     name = "Wim de With";
     email = "wf@dewith.io";
diff --git a/pkgs/by-name/gi/git-blame-someone-else/package.nix b/pkgs/by-name/gi/git-blame-someone-else/package.nix
index a79f71a32c59..d41febbb4120 100644
--- a/pkgs/by-name/gi/git-blame-someone-else/package.nix
+++ b/pkgs/by-name/gi/git-blame-someone-else/package.nix
@@ -1,12 +1,12 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation {
+stdenvNoCC.mkDerivation {
   pname = "git-blame-someone-else";
-  version = "0-unstable-6-13-2018";
+  version = "0-unstable-2018-06-13";
 
   src = fetchFromGitHub {
     owner = "jayphelps";
@@ -15,12 +15,10 @@ stdenv.mkDerivation {
     hash = "sha256-xraG1dR5Q8oDlUXARgh0ql8eRwH4bJWblJFjH1wJcys=";
   };
 
-  doCheck = true;
-
-  doInstallCheck = true;
+  makeFlags = [ "prefix=$(out)" ];
 
   meta = {
-    description = "Blame someone else for your bad code.";
+    description = "Blame someone else for your bad code";
     longDescription = ''
       A simple script to spoof a git commit as someone else. Created as a joke, not recommended for production use.
     '';
