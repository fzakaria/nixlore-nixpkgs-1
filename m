From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] haskell-language-server: support haskellPackages.ghc.version by default
Date: Fri, 17 Jan 2025 02:22:33 +0000
Message-ID: <374434.patch.eba76962a81e@nixpkgs.nixlore.dev>
In-Reply-To: <374434@nixpkgs.nixlore.dev>
References: <374434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374434/commits/eba76962a81e6e686507b01bc4b098658d82ee01
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/haskell/haskell-language-server/withWrapper.nix     | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix b/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix
index 0d343e055cbe..2beaa3ed8e45 100644
--- a/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix
+++ b/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix
@@ -9,7 +9,9 @@
   # Run
   #  $ nix-instantiate --eval -E 'with import <nixpkgs> {}; builtins.attrNames pkgs.haskell.packages'
   # to list for your nixpkgs version.
-  supportedGhcVersions ? [ "96" ],
+  supportedGhcVersions ? [
+    (lib.strings.replaceStrings [ "." ] [ "" ] (lib.versions.majorMinor haskellPackages.ghc.version))
+  ],
 
   # Whether to build hls with the dynamic run-time system.
   # See https://haskell-language-server.readthedocs.io/en/latest/troubleshooting.html#static-binaries for more information.
