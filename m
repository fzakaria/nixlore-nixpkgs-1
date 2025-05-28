From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmake: 3.31.7 -> 4.0.2
Date: Wed, 28 May 2025 18:40:17 +0000
Message-ID: <411837.patch.b8dcc234bb70@nixpkgs.nixlore.dev>
In-Reply-To: <411837@nixpkgs.nixlore.dev>
References: <411837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411837/commits/b8dcc234bb7084cbdc059f97cd6773034169fceb
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...ore-target-properties-from-pkg-config.diff | 32 -------------------
 pkgs/by-name/cm/cmake/package.nix             |  9 ++----
 2 files changed, 2 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/by-name/cm/cmake/008-FindCURL-Add-more-target-properties-from-pkg-config.diff

diff --git a/pkgs/by-name/cm/cmake/008-FindCURL-Add-more-target-properties-from-pkg-config.diff b/pkgs/by-name/cm/cmake/008-FindCURL-Add-more-target-properties-from-pkg-config.diff
deleted file mode 100644
index 8dfc354a9c20..000000000000
--- a/pkgs/by-name/cm/cmake/008-FindCURL-Add-more-target-properties-from-pkg-config.diff
+++ /dev/null
@@ -1,32 +0,0 @@
-diff --git a/Modules/FindCURL.cmake b/Modules/FindCURL.cmake
-index 5ce8a9046b..f7361308b7 100644
---- a/Modules/FindCURL.cmake
-+++ b/Modules/FindCURL.cmake
-@@ -239,9 +239,24 @@ if(CURL_FOUND)
-         IMPORTED_LOCATION_DEBUG "${CURL_LIBRARY_DEBUG}")
-     endif()
- 
--    if(CURL_USE_STATIC_LIBS AND MSVC)
--       set_target_properties(CURL::libcurl PROPERTIES
--           INTERFACE_LINK_LIBRARIES "normaliz.lib;ws2_32.lib;wldap32.lib")
-+    if(PC_CURL_FOUND)
-+      if(PC_CURL_LINK_LIBRARIES)
-+        set_property(TARGET CURL::libcurl PROPERTY
-+                     INTERFACE_LINK_LIBRARIES "${PC_CURL_LINK_LIBRARIES}")
-+      endif()
-+      if(PC_CURL_LDFLAGS_OTHER)
-+        set_property(TARGET CURL::libcurl PROPERTY
-+                     INTERFACE_LINK_OPTIONS "${PC_CURL_LDFLAGS_OTHER}")
-+      endif()
-+      if(PC_CURL_CFLAGS_OTHER)
-+        set_property(TARGET CURL::libcurl PROPERTY
-+                     INTERFACE_COMPILE_OPTIONS "${PC_CURL_CFLAGS_OTHER}")
-+      endif()
-+    else()
-+      if(CURL_USE_STATIC_LIBS AND MSVC)
-+         set_target_properties(CURL::libcurl PROPERTIES
-+             INTERFACE_LINK_LIBRARIES "normaliz.lib;ws2_32.lib;wldap32.lib")
-+      endif()
-     endif()
- 
-   endif()
diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index b4e3749dce91..530955052c5b 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     + lib.optionalString isMinimalBuild "-minimal"
     + lib.optionalString cursesUI "-cursesUI"
     + lib.optionalString qt5UI "-qt5UI";
-  version = "3.31.7";
+  version = "4.0.2";
 
   src = fetchurl {
     url = "https://cmake.org/files/v${lib.versions.majorMinor finalAttrs.version}/cmake-${finalAttrs.version}.tar.gz";
@@ -71,12 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
       replaceVars ./007-darwin-bsd-ps-abspath.diff {
         ps = lib.getExe ps;
       }
-    )
-    ++ [
-      # Backport of https://gitlab.kitware.com/cmake/cmake/-/merge_requests/9900
-      # Needed to correctly link curl in pkgsStatic.
-      ./008-FindCURL-Add-more-target-properties-from-pkg-config.diff
-    ];
+    );
 
   outputs =
     [ "out" ]
