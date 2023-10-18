From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] haskell-language-server: empty list removes all formatters
Date: Wed, 18 Oct 2023 14:28:58 +0000
Message-ID: <261848.patch.77908eaac0b3@nixpkgs.nixlore.dev>
In-Reply-To: <261848@nixpkgs.nixlore.dev>
References: <261848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261848/commits/77908eaac0b36702a6a054218309efad34955163
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on the discussion in
https://github.com/NixOS/nixpkgs/pull/261848
---
 .../tools/haskell/haskell-language-server/withWrapper.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix b/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix
index d9f74b493350..59a1303764ba 100644
--- a/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix
+++ b/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix
@@ -14,8 +14,10 @@
 # See https://haskell-language-server.readthedocs.io/en/latest/troubleshooting.html#static-binaries for more information.
 , dynamic ? true
 
-# which formatters are supported. An empty list means “all”.
-, supportedFormatters ? [ ]
+# Which formatters are supported. Pass `[]` to remove all formatters.
+#
+# Maintainers: if a new formatter is added, add it here and down in knownFormatters
+, supportedFormatters ? [ "ormolu" "fourmolu" "floskell" "stylish-haskell" ]
 }:
 
 # make sure the user only sets GHC versions that actually exist
@@ -126,7 +128,7 @@ let
         '';
       }))
       ((if dynamic then enableCabalFlag else disableCabalFlag) "dynamic")
-      (if supportedFormatters != [] then removeUnnecessaryFormatters else lib.id)
+      removeUnnecessaryFormatters
     ]
     ++ lib.optionals (!dynamic) [
       justStaticExecutables
