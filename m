From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/34] flutter: Remove runHooks in fetch-artifacts.nix runCommand
Date: Sun, 22 Oct 2023 18:49:01 +0000
Message-ID: <262789.patch.981831870d06@nixpkgs.nixlore.dev>
In-Reply-To: <262789@nixpkgs.nixlore.dev>
References: <262789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262789/commits/981831870d06f028245751b64fd5a3c012343ede
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/flutter/artifacts/fetch-artifacts.nix           | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix b/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix
index a0b7415b05ee..8c42c8a074a8 100644
--- a/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix
+++ b/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix
@@ -41,10 +41,6 @@ runCommand "flutter-artifacts-${platform}"
     inherit platform;
   };
 } ''
-  runHook preBuild
-
   mkdir -p "$out"
   HOME="$NIX_BUILD_TOP" FLUTTER_CACHE_DIR="$out" flutter precache -v '--${platform}' ${builtins.concatStringsSep " " (map (p: "'--no-${p}'") (lib.remove platform platforms))}
-
-  runHook postBuild
 ''
