From: "Someone" <newkozlukov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] opencv4: extend the comment about cxxdev
Date: Sun, 17 Dec 2023 00:46:53 +0000
Message-ID: <274860.patch.e326909cf3b4@nixpkgs.nixlore.dev>
In-Reply-To: <274860@nixpkgs.nixlore.dev>
References: <274860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274860/commits/e326909cf3b43780228b36518b16301b0691513f
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/libraries/opencv/4.x.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index 7adea04a6a84..48cc2adc6c75 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -474,7 +474,8 @@ effectiveStdenv.mkDerivation {
       "$out/lib/pkgconfig/opencv4.pc"
     mkdir "$cxxdev"
   ''
-  # Temporary fix for https://github.com/NixOS/nixpkgs/issues/276691
+  # fix deps not progagating from opencv4.cxxdev if cuda is disabled
+  # see https://github.com/NixOS/nixpkgs/issues/276691
   + lib.optionalString (!enableCuda) ''
     mkdir -p "$cxxdev/nix-support"
     echo "''${!outputDev}" >> "$cxxdev/nix-support/propagated-build-inputs"
