From: "Mandy Schoep" <2277717+OhMyMndy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix: build Pulumi with Go 1.22
Date: Mon, 09 Dec 2024 11:24:34 +0000
Message-ID: <363539.patch.fb205d4d1d17@nixpkgs.nixlore.dev>
In-Reply-To: <363539@nixpkgs.nixlore.dev>
References: <363539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363539/commits/fb205d4d1d17e6f16d8c667f5d6cd2214619949a
X-GitHub-Login: OhMyMndy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix         | 6 ++++++
 pkgs/tools/admin/pulumi-bin/default.nix | 5 +++--
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index db4b1172bc5d..ac4b637b9367 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16432,6 +16432,12 @@
     githubId = 49906709;
     name = "Dakota";
   };
+  ohmymndy = {
+    email = "mandyschoep@gmail.com";
+    github = "OhMyMndy";
+    githubId = 227771;
+    name = "Mandy Schoep";
+  };
   oida = {
     email = "oida@posteo.de";
     github = "oida";
diff --git a/pkgs/tools/admin/pulumi-bin/default.nix b/pkgs/tools/admin/pulumi-bin/default.nix
index 5c152d4d008c..148fdb7309ba 100644
--- a/pkgs/tools/admin/pulumi-bin/default.nix
+++ b/pkgs/tools/admin/pulumi-bin/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, autoPatchelfHook, makeWrapper, installShellFiles }:
+{ lib, stdenv, fetchurl, autoPatchelfHook, makeWrapper, installShellFiles , go_1_22 }:
 
 let
   data = import ./data.nix {};
@@ -23,7 +23,7 @@ in stdenv.mkDerivation {
       --zsh  <($out/bin/pulumi completion zsh)
   '';
 
-  nativeBuildInputs = [ installShellFiles ] ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook makeWrapper ];
+  nativeBuildInputs = [ installShellFiles go_1_22 ] ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook makeWrapper ];
   buildInputs = [ stdenv.cc.cc.libgcc or null ];
 
   meta = with lib; {
@@ -37,6 +37,7 @@ in stdenv.mkDerivation {
       peterromfeldhk
       jlesquembre
       cpcloud
+      ohmymndy
     ];
     hydraPlatforms = [ ]; # Hydra fails with "Output limit exceeded"
   };
