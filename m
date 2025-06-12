From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odin: dev-2025-04 -> dev-2025-06
Date: Thu, 12 Jun 2025 15:03:45 +0000
Message-ID: <416170.patch.a167dcb961c3@nixpkgs.nixlore.dev>
In-Reply-To: <416170@nixpkgs.nixlore.dev>
References: <416170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416170/commits/a167dcb961c32f7baea11c8ae5c7ed17852fd6cb
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/od/odin/darwin-remove-impure-links.patch | 12 ++++++------
 pkgs/by-name/od/odin/package.nix                     |  4 ++--
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/od/odin/darwin-remove-impure-links.patch b/pkgs/by-name/od/odin/darwin-remove-impure-links.patch
index eb7fa04c415a..3716c6662efd 100644
--- a/pkgs/by-name/od/odin/darwin-remove-impure-links.patch
+++ b/pkgs/by-name/od/odin/darwin-remove-impure-links.patch
@@ -1,12 +1,12 @@
 diff --git a/src/linker.cpp b/src/linker.cpp
-index ec165ef7d..91a28b8fc 100644
+index 2210c13..803b654 100644
 --- a/src/linker.cpp
 +++ b/src/linker.cpp
-@@ -769,18 +769,6 @@ try_cross_linking:;
- 			gbString platform_lib_str = gb_string_make(heap_allocator(), "");
- 			defer (gb_string_free(platform_lib_str));
- 			if (build_context.metrics.os == TargetOs_darwin) {
--				platform_lib_str = gb_string_appendc(platform_lib_str, "-Wl,-syslibroot /Library/Developer/CommandLineTools/SDKs/MacOSX.sdk -L/usr/local/lib ");
+@@ -779,18 +779,6 @@ try_cross_linking:;
+ 				}
+ 				platform_lib_str = gb_string_append_fmt(platform_lib_str, "--sysroot %s ", darwin_sdk_path);
+ 
+-				platform_lib_str = gb_string_appendc(platform_lib_str, "-L/usr/local/lib ");
 -
 -				// Homebrew's default library path, checking if it exists to avoid linking warnings.
 -				if (gb_file_exists("/opt/homebrew/lib")) {
diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
index 6fea6313b0f2..183abca3996b 100644
--- a/pkgs/by-name/od/odin/package.nix
+++ b/pkgs/by-name/od/odin/package.nix
@@ -12,13 +12,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "odin";
-  version = "dev-2025-04";
+  version = "dev-2025-06";
 
   src = fetchFromGitHub {
     owner = "odin-lang";
     repo = "Odin";
     tag = finalAttrs.version;
-    hash = "sha256-dVC7MgaNdgKy3X9OE5ZcNCPnuDwqXszX9iAoUglfz2k=";
+    hash = "sha256-Dhy62+ccIjXUL/lK8IQ+vvGEsTrd153tPp4WIdl3rh4=";
   };
 
   patches = [
