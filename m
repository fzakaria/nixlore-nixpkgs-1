From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] distrobuilder: fix non-x86 builds
Date: Wed, 18 Sep 2024 12:12:33 +0000
Message-ID: <342784.patch.cc1d7dcc9d2b@nixpkgs.nixlore.dev>
In-Reply-To: <342784@nixpkgs.nixlore.dev>
References: <342784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342784/commits/cc1d7dcc9d2b79db2278ea5075bcde6cdd426469
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/distrobuilder/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/virtualization/distrobuilder/default.nix b/pkgs/tools/virtualization/distrobuilder/default.nix
index ed53623e5454..455e6f108c88 100644
--- a/pkgs/tools/virtualization/distrobuilder/default.nix
+++ b/pkgs/tools/virtualization/distrobuilder/default.nix
@@ -12,18 +12,21 @@
 , nixosTests
 , pkg-config
 , squashfsTools
+, stdenv
 , wimlib
 }:
 
 let
   bins = [
-    cdrkit
     coreutils
     debootstrap
     gnupg
     gnutar
-    hivex
     squashfsTools
+  ] ++ lib.optionals stdenv.isx86_64 [
+    # repack-windows deps
+    cdrkit
+    hivex
     wimlib
   ];
 in
