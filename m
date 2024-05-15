From: "Magnus Viernickel" <magnus.viernickel@wire.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.mkDrivation: unset GHC_PACKAGE_PATH also in checkPhase
Date: Wed, 15 May 2024 11:13:52 +0000
Message-ID: <311912.patch.3c0914d2240c@nixpkgs.nixlore.dev>
In-Reply-To: <311912@nixpkgs.nixlore.dev>
References: <311912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311912/commits/3c0914d2240c88bf60c9474f0f2e15e5911e1678
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/haskell/cabal/commit/d6e38041a7c778fadf8f416015bb1067a89ae75c
Cabal checks for the absence of this environment variable when running
./Setup test.
---
 pkgs/development/haskell-modules/generic-builder.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index f9acdd0f4a27..0dd36c57fc05 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -567,11 +567,16 @@ stdenv.mkDerivation ({
   # `--test-option`, so Cabal passes it to the underlying test suite binary.
   checkPhase = ''
     runHook preCheck
+
+    unset GHC_PACKAGE_PATH      # Cabal complains if this variable is set during check.
+
     checkFlagsArray+=(
       "--show-details=streaming"
       ${lib.escapeShellArgs (builtins.map (opt: "--test-option=${opt}") testFlags)}
     )
     ${setupCommand} test ${testTarget} $checkFlags ''${checkFlagsArray:+"''${checkFlagsArray[@]}"}
+    export GHC_PACKAGE_PATH="$packageConfDir:"
+
     runHook postCheck
   '';
 
