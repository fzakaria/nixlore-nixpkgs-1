From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] containerd: use standard attributes for make
Date: Sun, 17 Nov 2024 01:59:16 +0000
Message-ID: <356618.patch.5db7ee741022@nixpkgs.nixlore.dev>
In-Reply-To: <356618@nixpkgs.nixlore.dev>
References: <356618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356618/commits/5db7ee7410228267ec448abe6413e98e901b813c
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of inlining flags and targets, we can use standard attributes
and emulate `mkDerivations`'s default build and install phases to make
maintaining and overriding the expression much easier
---
 pkgs/by-name/co/containerd/package.nix | 27 ++++++++++++++++++--------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/co/containerd/package.nix b/pkgs/by-name/co/containerd/package.nix
index 9fcc063343ca..25f067e14d23 100644
--- a/pkgs/by-name/co/containerd/package.nix
+++ b/pkgs/by-name/co/containerd/package.nix
@@ -4,7 +4,6 @@
   buildGoModule,
   fetchFromGitHub,
   go-md2man,
-  installShellFiles,
   kubernetes,
   nixosTests,
   util-linux,
@@ -21,30 +20,42 @@ buildGoModule rec {
     hash = "sha256-DFAP+zjBYP2SpyD8KXGvI3i/PUZ6d4jdzGyFfr1lzj4=";
   };
 
+  postPatch = "patchShebangs .";
+
   vendorHash = null;
 
   nativeBuildInputs = [
     go-md2man
-    installShellFiles
     util-linux
   ];
 
   buildInputs = [ btrfs-progs ];
 
-  BUILDTAGS = lib.optionals (btrfs-progs == null) [ "no_btrfs" ];
+  tags = lib.optionals (btrfs-progs == null) [ "no_btrfs" ];
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+
+    "BUILDTAGS=${toString tags}"
+    "REVISION=${src.rev}"
+    "VERSION=v${version}"
+  ];
+
+  installTargets = [
+    "install"
+    "install-doc"
+    "install-man"
+  ];
 
   buildPhase = ''
     runHook preBuild
-    patchShebangs .
-    make binaries "VERSION=v${version}" "REVISION=${src.rev}"
+    make $makeFlags
     runHook postBuild
   '';
 
   installPhase = ''
     runHook preInstall
-    install -Dm555 bin/* -t $out/bin
-    installShellCompletion --bash contrib/autocomplete/ctr
-    installShellCompletion --zsh --name _ctr contrib/autocomplete/zsh_autocomplete
+    make $makeFlags $installTargets
     runHook postInstall
   '';
 
