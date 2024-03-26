From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] attic-client: remove `env` attribute
Date: Tue, 26 Mar 2024 19:45:23 +0000
Message-ID: <299288.patch.60a6ba968da5@nixpkgs.nixlore.dev>
In-Reply-To: <299288@nixpkgs.nixlore.dev>
References: <299288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299288/commits/60a6ba968da5145e5476b854c2941b347457490f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related to https://github.com/NixOS/nixpkgs/pull/292043
---
 pkgs/by-name/at/attic-client/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/at/attic-client/package.nix b/pkgs/by-name/at/attic-client/package.nix
index 0a08628624cc..e369f4e8dd6a 100644
--- a/pkgs/by-name/at/attic-client/package.nix
+++ b/pkgs/by-name/at/attic-client/package.nix
@@ -42,11 +42,6 @@ rustPlatform.buildRustPackage {
 
   ATTIC_DISTRIBUTOR = "attic";
 
-  # Workaround for https://github.com/NixOS/nixpkgs/issues/166205
-  env = lib.optionalAttrs stdenv.cc.isClang {
-    NIX_LDFLAGS = "-l${stdenv.cc.libcxx.cxxabi.libName}";
-  };
-
   # Attic interacts with Nix directly and its tests require trusted-user access
   # to nix-daemon to import NARs, which is not possible in the build sandbox.
   doCheck = false;
@@ -69,4 +64,3 @@ rustPlatform.buildRustPackage {
     mainProgram = "attic";
   };
 }
-
