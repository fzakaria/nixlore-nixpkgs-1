From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ja2-stracciatella: 0.21.0 -> 0.22.1
Date: Fri, 11 Dec 2026 14:33:05 +0000
Message-ID: <600839.patch.1a67bf62e53d@nixpkgs.nixlore.dev>
In-Reply-To: <600839@nixpkgs.nixlore.dev>
References: <600839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600839/commits/1a67bf62e53d034fe8242a1de650a670f4ab5003
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also unbreak
also add bendlas as maintainer

(cherry picked from commit 13963c216b70b299d0d79709ebb712ff818048c4)
---
 pkgs/by-name/ja/ja2-stracciatella/package.nix | 38 +++++++++----
 .../ja/ja2-stracciatella/sol2-gcc-15.patch    | 55 +++++++++++++++++++
 2 files changed, 83 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/by-name/ja/ja2-stracciatella/sol2-gcc-15.patch

diff --git a/pkgs/by-name/ja/ja2-stracciatella/package.nix b/pkgs/by-name/ja/ja2-stracciatella/package.nix
index 6c3ec9f82fc3..e7b2bb9ac025 100644
--- a/pkgs/by-name/ja/ja2-stracciatella/package.nix
+++ b/pkgs/by-name/ja/ja2-stracciatella/package.nix
@@ -11,6 +11,8 @@
   SDL2,
   fltk,
   lua5_3,
+  libGL,
+  libGLU,
   miniaudio,
   rapidjson,
   sol2,
@@ -19,24 +21,30 @@
 
 let
   stringTheory = fetchurl {
-    url = "https://github.com/zrax/string_theory/archive/3.8.tar.gz";
-    hash = "sha256-mq7pW3qRZs03/SijzbTl1txJHCSW/TO+gvRLWZh/11M=";
+    url = "https://github.com/zrax/string_theory/archive/3.9.tar.gz";
+    hash = "sha256-m7CpaXMZlkR5+BPZxh48Wh9X9+ilvG2xTLp0ia3cP0k=";
   };
 
   magicEnum = fetchurl {
     url = "https://github.com/Neargye/magic_enum/archive/v0.8.2.zip";
     hash = "sha256-oQ+mUDB8YJULcSploz+0bprJbqclhc+p/Pmsn1AsAes=";
   };
+
+  # sol2 3.5.0 does not compile with GCC >= 15; upstream ja2 carries these
+  # fixes in dependencies/lib-sol2/getter/gcc-15.patch for its vendored copy.
+  sol2' = sol2.overrideAttrs (prevAttrs: {
+    patches = (prevAttrs.patches or [ ]) ++ [ ./sol2-gcc-15.patch ];
+  });
 in
 stdenv.mkDerivation rec {
   pname = "ja2-stracciatella";
-  version = "0.21.0";
+  version = "0.22.1";
 
   src = fetchFromGitHub {
     owner = "ja2-stracciatella";
     repo = "ja2-stracciatella";
     tag = "v${version}";
-    hash = "sha256-zMCFDMSKcsYz5LjW8UJbBlSmuJX6ibr9zIS3BgZMgAg=";
+    hash = "sha256-26fOolu6Ru/0Xs4qLJfGLW1H5nekidyL0KHzpwMW/Y0=";
   };
 
   patches = [
@@ -66,11 +74,24 @@ stdenv.mkDerivation rec {
     SDL2
     fltk
     lua5_3
+    libGL
+    libGLU
     rapidjson
-    sol2
+    sol2'
     gtest
   ];
 
+  # ja2 includes `<miniaudio.h>` and `extras/stb_vorbis.c` relative to
+  # MINIAUDIO_INCLUDE_DIR, but miniaudio's CMake install does not ship
+  # stb_vorbis.c. Assemble a complete include tree in the build directory.
+  preConfigure = ''
+    miniaudioInclude=$NIX_BUILD_TOP/miniaudio-include
+    mkdir -p "$miniaudioInclude"
+    cp -r --no-preserve=mode ${lib.getDev miniaudio}/include/miniaudio/. "$miniaudioInclude/"
+    cp ${miniaudio.src}/extras/stb_vorbis.c "$miniaudioInclude/extras/stb_vorbis.c"
+    cmakeFlagsArray+=("-DMINIAUDIO_INCLUDE_DIR=$miniaudioInclude")
+  '';
+
   cargoRoot = "rust";
 
   cargoDeps = rustPlatform.fetchCargoVendor {
@@ -80,14 +101,13 @@ stdenv.mkDerivation rec {
       src
       cargoRoot
       ;
-    hash = "sha256-5KZa5ocn6Q4qUeRmm7Tymgg09dr6aZoAuJvtF32CXNg=";
+    hash = "sha256-57WTdQDBvPLr76qlFqute6720NMAwyCdni+EYiaAn6s=";
   };
 
   cmakeFlags = [
     (lib.cmakeBool "FLTK_SKIP_FLUID" true) # otherwise `find_package(FLTK)` fails
     (lib.cmakeBool "LOCAL_LUA_LIB" false)
     (lib.cmakeBool "LOCAL_MINIAUDIO_LIB" false)
-    (lib.cmakeFeature "MINIAUDIO_INCLUDE_DIR" "${miniaudio}")
     (lib.cmakeBool "LOCAL_RAPIDJSON_LIB" false)
     (lib.cmakeBool "LOCAL_SOL_LIB" false)
     (lib.cmakeBool "LOCAL_GTEST_LIB" false)
@@ -101,8 +121,6 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
-    # Fails to build on x86_64-linux as of 2025-03-16 and potentially earlier
-    broken = true;
     description = "Jagged Alliance 2, with community fixes";
     license = lib.licenses.mkLicense {
       shortName = "strategyFirst";
@@ -111,6 +129,6 @@ stdenv.mkDerivation rec {
       free = false;
     };
     homepage = "https://ja2-stracciatella.github.io/";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.bendlas ];
   };
 }
diff --git a/pkgs/by-name/ja/ja2-stracciatella/sol2-gcc-15.patch b/pkgs/by-name/ja/ja2-stracciatella/sol2-gcc-15.patch
new file mode 100644
index 000000000000..400086c7e321
--- /dev/null
+++ b/pkgs/by-name/ja/ja2-stracciatella/sol2-gcc-15.patch
@@ -0,0 +1,55 @@
+From 8f80cd79f60613b96c877cec2bba3efee2a78225 Mon Sep 17 00:00:00 2001
+From: martin nylin <martin.nylin@gmail.com>
+Date: Tue, 11 Mar 2025 20:58:43 +0100
+Subject: [PATCH 1/2] Change end() to sen() in usertype_container.hpp
+
+---
+ include/sol/usertype_container.hpp | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/include/sol/usertype_container.hpp b/include/sol/usertype_container.hpp
+index 6d25d2a8..3ff81724 100644
+--- a/include/sol/usertype_container.hpp
++++ b/include/sol/usertype_container.hpp
+@@ -1189,7 +1189,7 @@ namespace sol {
+ 			static int next_associative(std::true_type, lua_State* L_) {
+ 				iter& i = stack::unqualified_get<user<iter>>(L_, 1);
+ 				auto& it = i.it();
+-				auto& end = i.end();
++				auto& end = i.sen();
+ 				if (it == end) {
+ 					return stack::push(L_, lua_nil);
+ 				}
+
+From a6872ef46b08704b9069ebf83161f4637459ce63 Mon Sep 17 00:00:00 2001
+From: martin nylin <martin.nylin@gmail.com>
+Date: Tue, 11 Mar 2025 21:28:44 +0100
+Subject: [PATCH 2/2] Fix array index out of bounds in stack_field.hpp
+
+---
+ include/sol/stack_field.hpp | 12 +++++++++++-
+ 1 file changed, 11 insertions(+), 1 deletion(-)
+
+diff --git a/include/sol/stack_field.hpp b/include/sol/stack_field.hpp
+index 9dd66e2e..3b815225 100644
+--- a/include/sol/stack_field.hpp
++++ b/include/sol/stack_field.hpp
+@@ -113,7 +113,17 @@ namespace sol { namespace stack {
+ 						lua_getglobal(L, &key[0]);
+ 					}
+ 					else {
+-						lua_getfield(L, tableindex, &key[0]);
++						if constexpr (std::is_same_v<std::decay_t<Key>, const char*>) {
++							// Handle const char* case
++							if (key != nullptr) {
++								lua_getfield(L, tableindex, key);
++							} else {
++								push(L, lua_nil);
++							}
++						} else {
++							// Handle std::string case
++							lua_getfield(L, tableindex, key.c_str());
++						}
+ 					}
+ 				}
+ 				else if constexpr (std::is_same_v<T, meta_function>) {
