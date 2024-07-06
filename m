From: "Jeremy Baxter" <jeremy@baxters.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] dmd: reorder function arguments
Date: Sat, 06 Jul 2024 07:00:10 +0000
Message-ID: <324982.patch.2c470a0748d4@nixpkgs.nixlore.dev>
In-Reply-To: <324982@nixpkgs.nixlore.dev>
References: <324982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324982/commits/2c470a0748d42f4022909ee6153c278ad744248e
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dmd/generic.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/dm/dmd/generic.nix b/pkgs/by-name/dm/dmd/generic.nix
index 9a1368973db0..3b4569b84401 100644
--- a/pkgs/by-name/dm/dmd/generic.nix
+++ b/pkgs/by-name/dm/dmd/generic.nix
@@ -5,22 +5,22 @@
 
 { stdenv
 , lib
+, callPackage
 , fetchFromGitHub
-, removeReferencesTo
+, fetchpatch
+, installShellFiles
 , makeWrapper
-, which
+, removeReferencesTo
+, targetPackages
 , writeTextFile
+, bash
 , curl
-, tzdata
-, gdb
 , Foundation
-, callPackage
-, targetPackages
-, fetchpatch
-, bash
-, installShellFiles
+, gdb
 , git
+, tzdata
 , unzip
+, which
 , dmdBootstrap ? callPackage ./bootstrap.nix { }
 , dmdBin ? "${dmdBootstrap}/bin"
 }:
