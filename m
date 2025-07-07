From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sudo-rs: fix manpages install
Date: Mon, 07 Jul 2025 18:10:27 +0000
Message-ID: <423278.patch.d8205dc44361@nixpkgs.nixlore.dev>
In-Reply-To: <423278@nixpkgs.nixlore.dev>
References: <423278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423278/commits/d8205dc4436194a22d00813391de853a6e324da6
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sudo-rs/package.nix | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/su/sudo-rs/package.nix b/pkgs/by-name/su/sudo-rs/package.nix
index dda0dbf038a6..f2ea26c1eb0d 100644
--- a/pkgs/by-name/su/sudo-rs/package.nix
+++ b/pkgs/by-name/su/sudo-rs/package.nix
@@ -1,12 +1,10 @@
 {
   lib,
-  bash,
   fetchFromGitHub,
   installShellFiles,
   nix-update-script,
   nixosTests,
   pam,
-  pandoc,
   rustPlatform,
   tzdata,
 }:
@@ -24,26 +22,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
   useFetchCargoVendor = true;
   cargoHash = "sha256-o3//zJxB6CNHQl1DtfmFnSBP9npC4I9/hRuzpWrKoNs=";
 
-  nativeBuildInputs = [
-    installShellFiles
-    pandoc
-  ];
+  nativeBuildInputs = [ installShellFiles ];
 
   buildInputs = [ pam ];
 
-  # Don't attempt to generate the docs in a (pan)Docker container
   postPatch = ''
-    substituteInPlace util/generate-docs.sh \
-      --replace-fail "/usr/bin/env bash" ${lib.getExe bash} \
-      --replace-fail util/pandoc.sh pandoc
-
     substituteInPlace build.rs \
       --replace-fail "/usr/share/zoneinfo" "${tzdata}/share/zoneinfo"
   '';
 
   postInstall = ''
-    ./util/generate-docs.sh
-    installManPage target/docs/man/*
+    for man_fn in docs/man/*.man; do
+      man_fn_fixed="$(echo "$man_fn" | sed -e 's,\.man$,,')"
+      ln -vs $(basename "$man_fn") "$man_fn_fixed"
+      installManPage "$man_fn_fixed"
+    done
   '';
 
   checkFlags = map (t: "--skip=${t}") [
