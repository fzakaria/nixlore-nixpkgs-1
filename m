From: "Sascha Grunert" <sgrunert@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cri-o: 1.31.3 -> 1.32.0
Date: Tue, 28 Jan 2025 09:18:30 +0000
Message-ID: <377510.patch.17b3ef77f0b2@nixpkgs.nixlore.dev>
In-Reply-To: <377510@nixpkgs.nixlore.dev>
References: <377510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377510/commits/17b3ef77f0b2a9072665eb3b88989b8dbc503d6a
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sascha Grunert <sgrunert@redhat.com>
---
 pkgs/applications/virtualization/cri-o/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/cri-o/default.nix b/pkgs/applications/virtualization/cri-o/default.nix
index 9e4c406e27b4..e202d039aabe 100644
--- a/pkgs/applications/virtualization/cri-o/default.nix
+++ b/pkgs/applications/virtualization/cri-o/default.nix
@@ -12,17 +12,18 @@
   lvm2,
   pkg-config,
   nixosTests,
+  go-md2man,
 }:
 
 buildGoModule rec {
   pname = "cri-o";
-  version = "1.31.3";
+  version = "1.32.0";
 
   src = fetchFromGitHub {
     owner = "cri-o";
     repo = "cri-o";
     rev = "v${version}";
-    hash = "sha256-uoB5v+dl3895sW597f/Y49E2BJvy89871xu/rqWd7kw=";
+    hash = "sha256-bjZjmgIYFroyUdBeUbrRz7dD0yQOqc9TDsGxvle1PnE=";
   };
   vendorHash = null;
 
@@ -34,6 +35,7 @@ buildGoModule rec {
   ];
   nativeBuildInputs = [
     installShellFiles
+    go-md2man
     pkg-config
   ];
 
@@ -54,6 +56,7 @@ buildGoModule rec {
   BUILDTAGS = "apparmor seccomp selinux containers_image_openpgp containers_image_ostree_stub";
   buildPhase = ''
     runHook preBuild
+    sed -i 's;\thack/;\tbash ./hack/;g' Makefile
     make binaries docs BUILDTAGS="$BUILDTAGS"
     runHook postBuild
   '';
