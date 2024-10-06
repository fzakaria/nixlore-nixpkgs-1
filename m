From: "Timothy Klim" <git@timothyklim.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Do not add --undefined-version to clang ldflags on macOS
Date: Sun, 06 Oct 2024 03:21:20 +0000
Message-ID: <346790.patch.9f016980cdd4@nixpkgs.nixlore.dev>
In-Reply-To: <346790@nixpkgs.nixlore.dev>
References: <346790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346790/commits/9f016980cdd404ca25536853c5768b72ac18af60
X-GitHub-Login: timothyklim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index d5f7f0a8405a..7ce6666f0330 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -729,7 +729,9 @@ let
             lib.optionals (!stdenv.targetPlatform.isWasm && !stdenv.targetPlatform.isFreeBSD)
               (
                 [ "-L${targetLlvmLibraries.libunwind}/lib" ]
-                ++ lib.optional (lib.versionAtLeast metadata.release_version "17") "--undefined-version"
+                ++ lib.optional (
+                  lib.versionAtLeast metadata.release_version "17" && !stdenv.targetPlatform.isDarwin
+                ) "--undefined-version"
               );
         }
       );
