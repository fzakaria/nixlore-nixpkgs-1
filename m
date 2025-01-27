From: "HackerNCoder" <hackerncoder@encryptionin.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] megasync: Use substituteInPlace instead of patch for ISOLATED_GFX
Date: Mon, 27 Jan 2025 13:11:33 +0000
Message-ID: <377302.patch.6686f92e1a98@nixpkgs.nixlore.dev>
In-Reply-To: <377302@nixpkgs.nixlore.dev>
References: <377302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377302/commits/6686f92e1a988e25379e6a575a228c1106e497b0
X-GitHub-Login: hackerncoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/megasync/default.nix         |  2 +-
 .../megasync/megasync-disable-isolated-gfx.patch    | 13 -------------
 2 files changed, 1 insertion(+), 14 deletions(-)
 delete mode 100644 pkgs/applications/misc/megasync/megasync-disable-isolated-gfx.patch

diff --git a/pkgs/applications/misc/megasync/default.nix b/pkgs/applications/misc/megasync/default.nix
index a5e02c460e43..d04ef8ad66e7 100644
--- a/pkgs/applications/misc/megasync/default.nix
+++ b/pkgs/applications/misc/megasync/default.nix
@@ -104,11 +104,11 @@ mkDerivation rec {
       hash = "sha256-11XWctv1veUEguc9Xvz2hMYw26CaCwu6M4hyA+5r81U=";
     })
     ./megasync-fix-cmake-install-bindir.patch
-    ./megasync-disable-isolated-gfx.patch # it requires freeimage. Did not work when set as cmakeFlag
     ./dont-fetch-clang-format.patch
   ];
 
   postPatch = ''
+    substituteInPlace cmake/modules/desktopapp_options.cmake --replace-fail "ENABLE_ISOLATED_GFX ON" "ENABLE_ISOLATED_GFX OFF"
     for file in $(find src/ -type f \( -iname configure -o -iname \*.sh \) ); do
       substituteInPlace "$file" --replace "/bin/bash" "${stdenv.shell}"
     done
diff --git a/pkgs/applications/misc/megasync/megasync-disable-isolated-gfx.patch b/pkgs/applications/misc/megasync/megasync-disable-isolated-gfx.patch
deleted file mode 100644
index a92451301a0e..000000000000
--- a/pkgs/applications/misc/megasync/megasync-disable-isolated-gfx.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/cmake/modules/desktopapp_options.cmake b/cmake/modules/desktopapp_options.cmake
-index cedbe6ed4..bc8f47494 100644
---- a/cmake/modules/desktopapp_options.cmake
-+++ b/cmake/modules/desktopapp_options.cmake
-@@ -27,7 +27,7 @@ if (ENABLE_DESKTOP_APP)
-     set(USE_LIBUV ON) # Used by the Qt Desktop App: Includes the library and turns on internal web and ftp server functionality in the SDK.
-     set(ENABLE_LOG_PERFORMANCE ON)
-     set(ENABLE_QT_BINDINGS ON)
--    set(ENABLE_ISOLATED_GFX ON)
-+    set(ENABLE_ISOLATED_GFX OFF)
- endif()
- 
- include(sdklib_options)
