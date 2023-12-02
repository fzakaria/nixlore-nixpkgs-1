From: "Emily Trau" <13267947+emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "patchutils: add man pages"
Date: Sat, 02 Dec 2023 03:00:45 +0000
Message-ID: <271581.patch.9450e16ad125@nixpkgs.nixlore.dev>
In-Reply-To: <271581@nixpkgs.nixlore.dev>
References: <271581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271581/commits/9450e16ad12586885b2ac3836c83d384aebac426
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/patchutils/generic.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/tools/text/patchutils/generic.nix b/pkgs/tools/text/patchutils/generic.nix
index aaf656abe408..d1cd4334e119 100644
--- a/pkgs/tools/text/patchutils/generic.nix
+++ b/pkgs/tools/text/patchutils/generic.nix
@@ -11,8 +11,6 @@ stdenv.mkDerivation rec {
     inherit sha256;
   };
 
-  outputs = [ "man" "out" ];
-
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ perl ] ++ extraBuildInputs;
   hardeningDisable = [ "format" ];
@@ -25,9 +23,6 @@ stdenv.mkDerivation rec {
       wrapProgram "$bin" \
         --prefix PATH : "$out/bin"
     done
-
-    mkdir -p $man/share/man/man1
-    cp doc/*.1 $man/share/man/man1
   '';
 
   doCheck = lib.versionAtLeast version "0.3.4";
