From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <koopac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] rPackages.rgoslin: fix build
Date: Wed, 12 Jun 2024 21:27:26 +0000
Message-ID: <319388.patch.68a901260614@nixpkgs.nixlore.dev>
In-Reply-To: <319388@nixpkgs.nixlore.dev>
References: <319388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319388/commits/68a9012606146432c03bd0ed2f864ba6723c552d
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Remove unnecessary patch
- Disable parallel building, removes header file before it's used
---
 pkgs/development/r-modules/default.nix           |  2 +-
 pkgs/development/r-modules/patches/rgoslin.patch | 12 ------------
 2 files changed, 1 insertion(+), 13 deletions(-)
 delete mode 100644 pkgs/development/r-modules/patches/rgoslin.patch

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index eddf60b43c71..1b6d8b49d137 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1489,7 +1489,7 @@ let
     });
 
     rgoslin = old.rgoslin.overrideAttrs (attrs: {
-      patches = [ ./patches/rgoslin.patch ];
+      enableParallelBuilding = false;
     });
 
     rpanel = old.rpanel.overrideAttrs (attrs: {
diff --git a/pkgs/development/r-modules/patches/rgoslin.patch b/pkgs/development/r-modules/patches/rgoslin.patch
deleted file mode 100644
index 4e17b69b383f..000000000000
--- a/pkgs/development/r-modules/patches/rgoslin.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/src/cppgoslin/cppgoslin/domain/StringFunctions.h b/src/cppgoslin/cppgoslin/domain/StringFunctions.h
-index 70e8544..de5c040 100644
---- a/src/cppgoslin/cppgoslin/domain/StringFunctions.h
-+++ b/src/cppgoslin/cppgoslin/domain/StringFunctions.h
-@@ -35,6 +35,7 @@ SOFTWARE.
- #include "cppgoslin/domain/Element.h"
- #include <algorithm>
- #include <cctype>
-+#include <cstdint>
- 
- 
- #define contains_val(X, Y) ((X).find(Y) != (X).end())
