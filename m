From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] p4est: use mpiCheckPhaseHook
Date: Fri, 28 Feb 2025 21:03:23 +0000
Message-ID: <385898.patch.5c5accb6977e@nixpkgs.nixlore.dev>
In-Reply-To: <385898@nixpkgs.nixlore.dev>
References: <385898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385898/commits/5c5accb6977e3502311cbc16762267281072413c
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/p4est/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/science/math/p4est/default.nix b/pkgs/development/libraries/science/math/p4est/default.nix
index 4f2e1bcc159c..24b1b75a011e 100644
--- a/pkgs/development/libraries/science/math/p4est/default.nix
+++ b/pkgs/development/libraries/science/math/p4est/default.nix
@@ -7,6 +7,7 @@
   p4est-withMetis ? true,
   metis,
   p4est-sc,
+  mpiCheckPhaseHook,
 }:
 
 let
@@ -56,6 +57,10 @@ stdenv.mkDerivation {
     doCheck
     ;
 
+  nativeCheckInputs = lib.optionals mpiSupport [
+    mpiCheckPhaseHook
+  ];
+
   meta = {
     branch = "prev3-develop";
     description = "Parallel AMR on Forests of Octrees";
