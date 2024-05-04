From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ostree.tests.musl: init
Date: Sat, 04 May 2024 17:08:13 +0000
Message-ID: <309072.patch.80d505f118cc@nixpkgs.nixlore.dev>
In-Reply-To: <309072@nixpkgs.nixlore.dev>
References: <309072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309072/commits/80d505f118cc00496479115ca674e061956b80de
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would have caught the build regression introduced by
1a56b3515b84 ("ostree: version bump and removing old patches") and
fixed by 966f79bea66d ("pkgsMusl.ostree: fix build").
---
 pkgs/tools/misc/ostree/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/ostree/default.nix b/pkgs/tools/misc/ostree/default.nix
index caccfbec9b69..cab9aba3d90c 100644
--- a/pkgs/tools/misc/ostree/default.nix
+++ b/pkgs/tools/misc/ostree/default.nix
@@ -8,6 +8,7 @@
 , gobject-introspection
 , gjs
 , nixosTests
+, pkgsCross
 , curl
 , glib
 , systemd
@@ -140,6 +141,7 @@ in stdenv.mkDerivation rec {
 
   passthru = {
     tests = {
+      musl = pkgsCross.musl64.ostree;
       installedTests = nixosTests.installed-tests.ostree;
     };
   };
