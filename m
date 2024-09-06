From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meson.setupHook: support setOutputFlags
Date: Fri, 06 Sep 2024 13:13:39 +0000
Message-ID: <340089.patch.4758940687f5@nixpkgs.nixlore.dev>
In-Reply-To: <340089@nixpkgs.nixlore.dev>
References: <340089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340089/commits/4758940687f53d23c94d662927955e826e0428b5
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This matches the behaviour of the default configurePhase.  I have
deliberately not copied that having only a single output means these
flags are not set by default, because that's something we should be
moving away from in stdenv, but an explicit opt out is still useful,
for example when building in a nix-shell.
---
 pkgs/by-name/me/meson/setup-hook.sh | 28 +++++++++++++++-------------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/me/meson/setup-hook.sh b/pkgs/by-name/me/meson/setup-hook.sh
index 55ea8b5c1d97..7305d9c1c03e 100644
--- a/pkgs/by-name/me/meson/setup-hook.sh
+++ b/pkgs/by-name/me/meson/setup-hook.sh
@@ -10,19 +10,21 @@ mesonConfigurePhase() {
     fi
 
     # See multiple-outputs.sh and meson’s coredata.py
-    flagsArray+=(
-        "--libdir=${!outputLib}/lib"
-        "--libexecdir=${!outputLib}/libexec"
-        "--bindir=${!outputBin}/bin"
-        "--sbindir=${!outputBin}/sbin"
-        "--includedir=${!outputInclude}/include"
-        "--mandir=${!outputMan}/share/man"
-        "--infodir=${!outputInfo}/share/info"
-        "--localedir=${!outputLib}/share/locale"
-        "-Dauto_features=${mesonAutoFeatures:-enabled}"
-        "-Dwrap_mode=${mesonWrapMode:-nodownload}"
-        "--buildtype=${mesonBuildType:-plain}"
-    )
+    if [ -n "${setOutputFlags-1}" ]; then
+        flagsArray+=(
+            "--libdir=${!outputLib}/lib"
+            "--libexecdir=${!outputLib}/libexec"
+            "--bindir=${!outputBin}/bin"
+            "--sbindir=${!outputBin}/sbin"
+            "--includedir=${!outputInclude}/include"
+            "--mandir=${!outputMan}/share/man"
+            "--infodir=${!outputInfo}/share/info"
+            "--localedir=${!outputLib}/share/locale"
+            "-Dauto_features=${mesonAutoFeatures:-enabled}"
+            "-Dwrap_mode=${mesonWrapMode:-nodownload}"
+            "--buildtype=${mesonBuildType:-plain}"
+        )
+    fi
 
     concatTo flagsArray mesonFlags mesonFlagsArray
 
