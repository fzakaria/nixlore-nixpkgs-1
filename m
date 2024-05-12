From: "Tom Sydney Kerckhove" <syd@cs-syd.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell: Allow building packages with GHC 9.10
Date: Sun, 12 May 2024 10:26:03 +0000
Message-ID: <311025.patch.6b5494ffd5da@nixpkgs.nixlore.dev>
In-Reply-To: <311025@nixpkgs.nixlore.dev>
References: <311025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311025/commits/6b5494ffd5daa8dc0de4741064dc3e71a6a536d1
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #311024
---
 pkgs/development/haskell-modules/generic-builder.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index f9acdd0f4a27..6b85f63f6839 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -567,6 +567,9 @@ stdenv.mkDerivation ({
   # `--test-option`, so Cabal passes it to the underlying test suite binary.
   checkPhase = ''
     runHook preCheck
+
+    unset GHC_PACKAGE_PATH      # Cabal complains if this variable is set during check.
+
     checkFlagsArray+=(
       "--show-details=streaming"
       ${lib.escapeShellArgs (builtins.map (opt: "--test-option=${opt}") testFlags)}
