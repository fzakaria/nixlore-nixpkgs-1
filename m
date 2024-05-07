From: "Slava Gorbunov" <slava@fizlesh.org.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.systems.elaborate: set hasSharedLibraries=true for ghcjs platform
Date: Tue, 07 May 2024 16:19:39 +0000
Message-ID: <309879.patch.b973bbf75e46@nixpkgs.nixlore.dev>
In-Reply-To: <309879@nixpkgs.nixlore.dev>
References: <309879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309879/commits/b973bbf75e46d2eeabc26b0639b0174d499422b4
X-GitHub-Login: sgrb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ghcjs platform currently supports only shared libraries, so
hasSharedLibraries should be true.

The absense of this attribute didn't cause errors prior to
recent refactorings of lib.systems, but as for now attempt to build any package
from pkgsCross.ghcjs.haskell.packages.ghc98 fails with
`attribute 'sharedLibrary' missing`
---
 lib/systems/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 7e9aadeef72e..a9630fd115bc 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -176,6 +176,7 @@ let
         (isAndroid || isGnu || isMusl                                  # Linux (allows multiple libcs)
          || isDarwin || isSunOS || isOpenBSD || isFreeBSD || isNetBSD  # BSDs
          || isCygwin || isMinGW                                        # Windows
+         || isGhcjs                                                    # ghc js cross-compilation
         ) && !isStatic;
 
       # The difference between `isStatic` and `hasSharedLibraries` is mainly the
