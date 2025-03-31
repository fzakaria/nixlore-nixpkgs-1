From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chawan: remove unused libseccomp in all platforms
Date: Mon, 31 Mar 2025 14:45:26 +0000
Message-ID: <394941.patch.a526613b64bb@nixpkgs.nixlore.dev>
In-Reply-To: <394941@nixpkgs.nixlore.dev>
References: <394941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394941/commits/a526613b64bbbe5de0e3403d3b9c83e4921ad1d8
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can remove the dependency since https://git.sr.ht/~bptato/chawan/commit/5c24b64fe5b242bdba68fe3d48489bed26b48eae.

Co-authored-by: bptato <nincsnevem662@gmail.com>
---
 pkgs/by-name/ch/chawan/package.nix | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ch/chawan/package.nix b/pkgs/by-name/ch/chawan/package.nix
index 662a283fe0ac..cdb802b357af 100644
--- a/pkgs/by-name/ch/chawan/package.nix
+++ b/pkgs/by-name/ch/chawan/package.nix
@@ -11,7 +11,6 @@
   pkg-config,
   zlib,
   unstableGitUpdater,
-  libseccomp,
   replaceVars,
 }:
 
@@ -46,15 +45,11 @@ stdenv.mkDerivation {
     pkg-config
   ];
 
-  buildInputs =
-    [
-      curlMinimal
-      ncurses
-      zlib
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      libseccomp
-    ];
+  buildInputs = [
+    curlMinimal
+    ncurses
+    zlib
+  ];
 
   buildFlags = [
     "all"
