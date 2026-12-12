From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] scala_2_{12,13}: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:22:47 +0000
Message-ID: <601260.patch.21a9ce29e64d@nixpkgs.nixlore.dev>
In-Reply-To: <601260@nixpkgs.nixlore.dev>
References: <601260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601260/commits/21a9ce29e64d20b877d73d12fd4562590a8566ad
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/scala/2.x.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/scala/2.x.nix b/pkgs/development/compilers/scala/2.x.nix
index 5497b1909093..3131cb47c507 100644
--- a/pkgs/development/compilers/scala/2.x.nix
+++ b/pkgs/development/compilers/scala/2.x.nix
@@ -3,6 +3,7 @@
   lib,
   fetchurl,
   makeWrapper,
+  bashNonInteractive,
   jre,
   gnugrep,
   coreutils,
@@ -44,10 +45,15 @@ stdenv.mkDerivation rec {
     url = "https://www.scala-lang.org/files/archive/scala-${version}.tgz";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   propagatedBuildInputs = [ jre ];
 
   nativeBuildInputs = [ makeWrapper ];
 
+  buildInputs = [ bashNonInteractive ]; # Shebangs of the scripts in bin
+
   installPhase = ''
     runHook preInstall
     mkdir -p $out
