From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openmpi: fix comment interpolation darwin
Date: Wed, 14 Aug 2024 14:39:59 +0000
Message-ID: <334641.patch.976bc2254bda@nixpkgs.nixlore.dev>
In-Reply-To: <334641@nixpkgs.nixlore.dev>
References: <334641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334641/commits/976bc2254bda879c4f55425f90ea2838ea6bf82f
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove pmix as a Darwin dependency for openmpi by fixing an interpolation.
---
 pkgs/development/libraries/openmpi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
index 79afcbff17c4..ea98064820c2 100644
--- a/pkgs/development/libraries/openmpi/default.nix
+++ b/pkgs/development/libraries/openmpi/default.nix
@@ -226,7 +226,7 @@ stdenv.mkDerivation (finalAttrs: {
         ))
         (lib.concatStringsSep "\n")
       ]}
-      # A symlink to ${lib.getDev pmix}/bin/pmixcc upstreeam puts here as well
+      # A symlink to $\{lib.getDev pmix}/bin/pmixcc upstreeam puts here as well
       # from some reason.
       moveToOutput "bin/pcc" "''${!outputDev}"
 
