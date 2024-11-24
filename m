From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] lammps: remove mpi passthru
Date: Sun, 24 Nov 2024 20:03:16 +0000
Message-ID: <358798.patch.4596cae81690@nixpkgs.nixlore.dev>
In-Reply-To: <358798@nixpkgs.nixlore.dev>
References: <358798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358798/commits/4596cae81690944c9878a0ce67194a5310055c20
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scheduled for 24.05.

(cherry picked from commit 6c258ee2bd97c5211e582a59398cb1765f77ebb3)
---
 pkgs/by-name/la/lammps/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/la/lammps/package.nix b/pkgs/by-name/la/lammps/package.nix
index 496ea81b0b48..28e98e37dc38 100644
--- a/pkgs/by-name/la/lammps/package.nix
+++ b/pkgs/by-name/la/lammps/package.nix
@@ -70,9 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   passthru = {
-    # Remove these at some point - perhaps after release 23.11. See discussion at:
-    # https://github.com/NixOS/nixpkgs/pull/238771#discussion_r1235459961
-    mpi = throw "`lammps-mpi.passthru.mpi` was removed in favor of `extraBuildInputs`";
     inherit packages;
     inherit extraCmakeFlags;
     inherit extraBuildInputs;
