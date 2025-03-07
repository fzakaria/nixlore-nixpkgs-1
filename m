From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beam: fix locale errors on darwin
Date: Fri, 07 Mar 2025 03:40:37 +0000
Message-ID: <387791.patch.4c75cd4298e4@nixpkgs.nixlore.dev>
In-Reply-To: <387791@nixpkgs.nixlore.dev>
References: <387791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387791/commits/4c75cd4298e43f90d36bf0660243dded4f4090c4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

C.UTF-8 is non-standard and generates errors such as:

bash: warning: setlocale: LC_ALL: cannot change locale (C.UTF-8): Bad file descriptor
(cherry picked from commit a293bbb2107755be54ccaa25a40af583666e84ac)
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
