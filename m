From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/87] haskellPackages.ghc: disable split sections on windows
Date: Thu, 10 Jul 2025 21:33:58 +0000
Message-ID: <424162.patch.edba77eb82d7@nixpkgs.nixlore.dev>
In-Reply-To: <424162@nixpkgs.nixlore.dev>
References: <424162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424162/commits/edba77eb82d747a04385a165d44c11ca60401dcc
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/common-hadrian.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index f94890b91358..63ef692cee6b 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -110,7 +110,7 @@
         # While split sections are now enabled by default in ghc 8.8 for windows,
         # they seem to lead to `too many sections` errors when building base for
         # profiling.
-        ++ lib.optionals (!stdenv.targetPlatform.isWindows) [ "split_sections" ];
+        ++ (if stdenv.targetPlatform.isWindows then [ "no_split_sections" ] else [ "split_sections" ]);
     in
     baseFlavour + lib.concatMapStrings (t: "+${t}") transformers,
 
