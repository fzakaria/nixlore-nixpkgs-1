From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] magma: fix build with sm_90a
Date: Fri, 14 Jun 2024 03:48:22 +0000
Message-ID: <319711.patch.827e23ca24ab@nixpkgs.nixlore.dev>
In-Reply-To: <319711@nixpkgs.nixlore.dev>
References: <319711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319711/commits/827e23ca24ab77c00e37e546261adbcc34b91586
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/science/math/magma/generic.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
index 757a1b77dafc..6ac99dfa8a6c 100644
--- a/pkgs/development/libraries/science/math/magma/generic.nix
+++ b/pkgs/development/libraries/science/math/magma/generic.nix
@@ -87,12 +87,17 @@ let
   cudaArchitectures = (builtins.map cudaFlags.dropDot cudaCapabilities);
 
   cudaArchitecturesString = strings.concatStringsSep ";" cudaArchitectures;
+
+  # NOTE: MIN_ARCH *must* be parseable as an integer; various code paths in Magma do division and integer comparison.
   minArch =
     let
-      minArch' = builtins.head (builtins.sort strings.versionOlder cudaArchitectures);
+      oldestToNewest = builtins.sort strings.versionOlder cudaArchitectures;
+      oldestArch = builtins.head oldestToNewest;
+      # Some architectures have a suffix, like Hopper/Thor (9.0a)
+      oldestArchJustDigits = builtins.head (lib.strings.match "^([[:digit:]]+){1}[[:alpha:]]*$" oldestArch);
     in
     # "75" -> "750"  Cf. https://bitbucket.org/icl/magma/src/f4ec79e2c13a2347eff8a77a3be6f83bc2daec20/CMakeLists.txt#lines-273
-    "${minArch'}0";
+    "${oldestArchJustDigits}0";
 
 in
 
