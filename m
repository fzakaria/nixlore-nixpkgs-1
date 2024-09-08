From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] libtiff: 4.6.0 -> 4.7.0
Date: Sun, 08 Sep 2024 18:11:14 +0000
Message-ID: <340566.patch.919602500b57@nixpkgs.nixlore.dev>
In-Reply-To: <340566@nixpkgs.nixlore.dev>
References: <340566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340566/commits/919602500b571eea23fe580c62e9bad7a6d94447
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://libtiff.gitlab.io/libtiff/releases/v4.7.0.html

Fixed CVEs:
* CVE-2023-52356 https://gitlab.com/libtiff/libtiff/-/issues/622
* CVE-2024-7006 https://gitlab.com/libtiff/libtiff/-/issues/624

This update incorporates the `lerc` dependency declaration,
therefore we drop the corresponding patch, c.f.
https://gitlab.com/libtiff/libtiff/-/merge_requests/633
https://github.com/NixOS/nixpkgs/pull/320105
---
 pkgs/development/libraries/libtiff/default.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/libtiff/default.nix b/pkgs/development/libraries/libtiff/default.nix
index b66c8c288bc8..99fb5e644cfb 100644
--- a/pkgs/development/libraries/libtiff/default.nix
+++ b/pkgs/development/libraries/libtiff/default.nix
@@ -29,13 +29,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libtiff";
-  version = "4.6.0";
+  version = "4.7.0";
 
   src = fetchFromGitLab {
     owner = "libtiff";
     repo = "libtiff";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-qCg5qjsPPynCHIg0JsPJldwVdcYkI68zYmyNAKUCoyw=";
+    hash = "sha256-SuK9/a6OUAumEe1kz1itFJGKxJzbmHkBVLMnyXhIwmQ=";
   };
 
   patches = [
@@ -44,15 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
     # libc++abi 11 has an `#include <version>`, this picks up files name
     # `version` in the project's include paths
     ./rename-version.patch
-    # Fix static linking of `libtiff` via `pkg-config` not working
-    # because `libtiff` does not declare `Lerc` dependency.
-    # nixpkgs has `lerc` >= 4 which provides a `.pc` file.
-    # TODO: Close when https://gitlab.com/libtiff/libtiff/-/merge_requests/633 is merged and available
-    (fetchpatch {
-      name = "libtiff-4.pc-Fix-Requires.private-missing-Lerc.patch";
-      url = "https://gitlab.com/libtiff/libtiff/-/commit/ea882c3c240c14a897b9be38d815cc1893aafa59.patch";
-      hash = "sha256-C0xA3k1sgKmGJjEnyG9UxhXqYBYShKUDQsyjhbEDJbQ=";
-    })
   ];
 
   postPatch = ''
