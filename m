From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gforth: override swig, not swig3
Date: Wed, 11 Sep 2024 18:15:54 +0000
Message-ID: <341230.patch.7e26b553f973@nixpkgs.nixlore.dev>
In-Reply-To: <341230@nixpkgs.nixlore.dev>
References: <341230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341230/commits/7e26b553f973586112c5f227ebb514c1f8f8ff9d
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes one of two remaining usages of the top-level `swig3` expression.
(The other comes from older LLDB versions.)

Also removes use of overrideDerivation in favour of preferred overrideAttrs.
---
 pkgs/development/compilers/gforth/swig.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/gforth/swig.nix b/pkgs/development/compilers/gforth/swig.nix
index 8de29407cc46..92d4c2dcc97f 100644
--- a/pkgs/development/compilers/gforth/swig.nix
+++ b/pkgs/development/compilers/gforth/swig.nix
@@ -1,8 +1,12 @@
-{ swig3, fetchFromGitHub }:
+{
+  swig,
+  pcre,
+  fetchFromGitHub,
+}:
 
 ## for updating to swig4, see
 ## https://github.com/GeraldWodni/swig/pull/6
-swig3.overrideDerivation (old: {
+(swig.overrideAttrs (old: {
   version = "3.0.9-forth";
   src = fetchFromGitHub {
     owner = "GeraldWodni";
@@ -10,7 +14,6 @@ swig3.overrideDerivation (old: {
     rev = "a45b807e5f9d8ca1a43649c8265d2741a393862a";
     sha256 = "sha256-6nOOPFGFNaQInEkul0ZAh+ks9n3wqCQ6/tbduvG/To0=";
   };
-  configureFlags = old.configureFlags ++ [
-    "--enable-forth"
-  ];
-})
+  configureFlags = old.configureFlags ++ [ "--enable-forth" ];
+})).override
+  { pcre2 = pcre; }
