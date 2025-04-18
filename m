From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] checkbashisms: 2.23.7 -> 2.25.10
Date: Fri, 18 Apr 2025 15:26:39 +0000
Message-ID: <399771.patch.43926e7472bf@nixpkgs.nixlore.dev>
In-Reply-To: <399771@nixpkgs.nixlore.dev>
References: <399771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399771/commits/43926e7472bf11dc1b9a3fc88d93014c4e2a2d0f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://salsa.debian.org/debian/devscripts/-/blob/v2.25.10/debian/changelog
---
 pkgs/by-name/ch/checkbashisms/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ch/checkbashisms/package.nix b/pkgs/by-name/ch/checkbashisms/package.nix
index 1890b21d7cf1..d0f6f3e1ff69 100644
--- a/pkgs/by-name/ch/checkbashisms/package.nix
+++ b/pkgs/by-name/ch/checkbashisms/package.nix
@@ -8,31 +8,33 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.23.7";
   pname = "checkbashisms";
+  version = "2.25.10";
 
   src = fetchurl {
     url = "mirror://debian/pool/main/d/devscripts/devscripts_${finalAttrs.version}.tar.xz";
-    hash = "sha256-nOnlE1Ry2GR+L/tWZV4AOR6Omap6SormBc8OH/2fNgk=";
+    hash = "sha256-pEzXrKV/bZbYG7j5QXjRDATZRGLt0fhdpwTDbCoKcus=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
+
   buildInputs = [ perl ];
 
   buildPhase = ''
     runHook preBuild
 
     substituteInPlace ./scripts/checkbashisms.pl \
-      --replace '###VERSION###' "$version"
+      --replace-fail '###VERSION###' "${finalAttrs.version}"
 
     runHook postBuild
   '';
+
   installPhase = ''
     runHook preInstall
 
-    installManPage scripts/$pname.1
-    installShellCompletion --bash --name $pname scripts/$pname.bash_completion
-    install -D -m755 scripts/$pname.pl $out/bin/$pname
+    installManPage scripts/checkbashisms.1
+    installShellCompletion --bash --name checkbashisms scripts/checkbashisms.bash_completion
+    install -D -m755 scripts/checkbashisms.pl $out/bin/checkbashisms
 
     runHook postInstall
   '';
