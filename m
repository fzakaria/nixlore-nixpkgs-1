From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] qt6Packages.qtgrpc: drop upstreamed patch
Date: Wed, 11 Jun 2025 21:45:53 +0000
Message-ID: <415974.patch.a4bbc520930c@nixpkgs.nixlore.dev>
In-Reply-To: <415974@nixpkgs.nixlore.dev>
References: <415974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415974/commits/a4bbc520930c592ede3e1de9900c279ff8274d98
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 361352db0d9d6574a3f2dc9274180833e101800b)
---
 pkgs/development/libraries/qt-6/modules/qtgrpc.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtgrpc.nix b/pkgs/development/libraries/qt-6/modules/qtgrpc.nix
index 016f72f3074a..28092b27e13e 100644
--- a/pkgs/development/libraries/qt-6/modules/qtgrpc.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtgrpc.nix
@@ -1,6 +1,5 @@
 {
   qtModule,
-  fetchpatch,
   qtbase,
   qtdeclarative,
   protobuf,
@@ -10,14 +9,6 @@
 qtModule {
   pname = "qtgrpc";
 
-  patches = [
-    (fetchpatch {
-      name = "new-protobuf.patch";
-      url = "https://github.com/qt/qtgrpc/commit/514769d1bd595d0e54bbe34c0bd167636d4825dc.diff";
-      hash = "sha256-juNSijNlR6PHxiEVx72vMBSvcWYfR/T/yvpxAF+ZAKE=";
-    })
-  ];
-
   propagatedBuildInputs = [
     qtbase
     qtdeclarative
