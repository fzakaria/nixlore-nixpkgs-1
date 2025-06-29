From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meson: support enableParallelChecking
Date: Sun, 29 Jun 2025 16:35:26 +0000
Message-ID: <421048.patch.9678b77bf112@nixpkgs.nixlore.dev>
In-Reply-To: <421048@nixpkgs.nixlore.dev>
References: <421048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421048/commits/9678b77bf112987571ed04922a3639690dc447b3
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is backwards compatible, because enableParallelChecking is set by
default by stdenv if enableParallelBuilding is.
---
 doc/hooks/meson.section.md          | 1 +
 pkgs/by-name/me/meson/setup-hook.sh | 4 ++--
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/doc/hooks/meson.section.md b/doc/hooks/meson.section.md
index c3cd89b12e89..dcbe8b8f56cf 100644
--- a/doc/hooks/meson.section.md
+++ b/doc/hooks/meson.section.md
@@ -91,3 +91,4 @@ Meson setup hook.
 
 - `prefixKey`
 - `enableParallelBuilding`
+- `enableParallelChecking`
diff --git a/pkgs/by-name/me/meson/setup-hook.sh b/pkgs/by-name/me/meson/setup-hook.sh
index 5aa5b7ed3c02..7d9fd6de0e6d 100644
--- a/pkgs/by-name/me/meson/setup-hook.sh
+++ b/pkgs/by-name/me/meson/setup-hook.sh
@@ -63,9 +63,9 @@ mesonCheckPhase() {
         flagsArray+=("--timeout-multiplier=0")
     fi
 
-    # Parallel building is enabled by default.
+    # Parallel checking is enabled by default.
     local buildCores=1
-    if [ "${enableParallelBuilding-1}" ]; then
+    if [ "${enableParallelChecking-1}" ]; then
         buildCores="$NIX_BUILD_CORES"
     fi
 
