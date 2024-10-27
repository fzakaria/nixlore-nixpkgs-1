From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmake: Fix the FindCURL module
Date: Sun, 27 Oct 2024 05:55:43 +0000
Message-ID: <351573.patch.eb4f33e14c97@nixpkgs.nixlore.dev>
In-Reply-To: <351573@nixpkgs.nixlore.dev>
References: <351573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351573/commits/eb4f33e14c9710f445963ec7698c0395273ee37d
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This helps building `pkgsStatic` executables that link in `libcurl.a`.
Before this patch linker options for curl's own dependencies were
simply missing.
---
 ...ore-target-properties-from-pkg-config.diff | 32 +++++++++++++++++++
 pkgs/by-name/cm/cmake/package.nix             |  7 +++-
 2 files changed, 38 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/cm/cmake/008-FindCURL-Add-more-target-properties-from-pkg-config.diff

diff --git a/pkgs/by-name/cm/cmake/008-FindCURL-Add-more-target-properties-from-pkg-config.diff b/pkgs/by-name/cm/cmake/008-FindCURL-Add-more-target-properties-from-pkg-config.diff
new file mode 100644
index 000000000000..8dfc354a9c20
--- /dev/null
+++ b/pkgs/by-name/cm/cmake/008-FindCURL-Add-more-target-properties-from-pkg-config.diff
@@ -0,0 +1,32 @@
+diff --git a/Modules/FindCURL.cmake b/Modules/FindCURL.cmake
+index 5ce8a9046b..f7361308b7 100644
+--- a/Modules/FindCURL.cmake
++++ b/Modules/FindCURL.cmake
+@@ -239,9 +239,24 @@ if(CURL_FOUND)
+         IMPORTED_LOCATION_DEBUG "${CURL_LIBRARY_DEBUG}")
+     endif()
+ 
+-    if(CURL_USE_STATIC_LIBS AND MSVC)
+-       set_target_properties(CURL::libcurl PROPERTIES
+-           INTERFACE_LINK_LIBRARIES "normaliz.lib;ws2_32.lib;wldap32.lib")
++    if(PC_CURL_FOUND)
++      if(PC_CURL_LINK_LIBRARIES)
++        set_property(TARGET CURL::libcurl PROPERTY
++                     INTERFACE_LINK_LIBRARIES "${PC_CURL_LINK_LIBRARIES}")
++      endif()
++      if(PC_CURL_LDFLAGS_OTHER)
++        set_property(TARGET CURL::libcurl PROPERTY
++                     INTERFACE_LINK_OPTIONS "${PC_CURL_LDFLAGS_OTHER}")
++      endif()
++      if(PC_CURL_CFLAGS_OTHER)
++        set_property(TARGET CURL::libcurl PROPERTY
++                     INTERFACE_COMPILE_OPTIONS "${PC_CURL_CFLAGS_OTHER}")
++      endif()
++    else()
++      if(CURL_USE_STATIC_LIBS AND MSVC)
++         set_target_properties(CURL::libcurl PROPERTIES
++             INTERFACE_LINK_LIBRARIES "normaliz.lib;ws2_32.lib;wldap32.lib")
++      endif()
+     endif()
+ 
+   endif()
diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index 82563e56c2b0..64dccbba31a0 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -76,7 +76,12 @@ stdenv.mkDerivation (finalAttrs: {
     substituteAll {
       src = ./007-darwin-bsd-ps-abspath.diff;
       ps = lib.getExe ps;
-    });
+    })
+  ++ [
+    # Backport of https://gitlab.kitware.com/cmake/cmake/-/merge_requests/9900
+    # Needed to corretly link curl in pkgsStatic.
+    ./008-FindCURL-Add-more-target-properties-from-pkg-config.diff
+  ];
 
   outputs = [ "out" ] ++ lib.optionals buildDocs [ "man" "info" ];
   separateDebugInfo = true;
