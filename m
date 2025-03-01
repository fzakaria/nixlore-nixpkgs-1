From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beam: fix locale errors on darwin
Date: Sat, 01 Mar 2025 22:02:48 +0000
Message-ID: <386233.patch.a293bbb21077@nixpkgs.nixlore.dev>
In-Reply-To: <386233@nixpkgs.nixlore.dev>
References: <386233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386233/commits/a293bbb2107755be54ccaa25a40af583666e84ac
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

C.UTF-8 is non-standard and generates errors such as:

bash: warning: setlocale: LC_ALL: cannot change locale (C.UTF-8): Bad file descriptor
---
 pkgs/development/beam-modules/build-mix.nix   | 3 ++-
 pkgs/development/beam-modules/mix-release.nix | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
index ed286c4c2bd1..dd2d3f7dea97 100644
--- a/pkgs/development/beam-modules/build-mix.nix
+++ b/pkgs/development/beam-modules/build-mix.nix
@@ -57,7 +57,8 @@ let
           in
           "[${lib.concatStringsSep "," options}]";
 
-        LC_ALL = "C.UTF-8";
+        LANG = if stdenv.isLinux then "C.UTF-8" else "C";
+        LC_CTYPE = if stdenv.isLinux then "C.UTF-8" else "UTF-8";
 
         # add to ERL_LIBS so other modules can find at runtime.
         # http://erlang.org/doc/man/code.html#code-path
diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
index 5c5f833119aa..986ff9843864 100644
--- a/pkgs/development/beam-modules/mix-release.nix
+++ b/pkgs/development/beam-modules/mix-release.nix
@@ -134,7 +134,8 @@ stdenv.mkDerivation (
       in
       "[${lib.concatStringsSep "," options}]";
 
-    LC_ALL = "C.UTF-8";
+    LANG = if stdenv.isLinux then "C.UTF-8" else "C";
+    LC_CTYPE = if stdenv.isLinux then "C.UTF-8" else "UTF-8";
 
     postUnpack =
       ''
