From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waf: make executable runnable
Date: Fri, 07 Mar 2025 19:57:04 +0000
Message-ID: <388010.patch.55c3a3a64286@nixpkgs.nixlore.dev>
In-Reply-To: <388010@nixpkgs.nixlore.dev>
References: <388010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388010/commits/55c3a3a64286464e64d27ca100f4043683c6e7fc
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/hooks/waf.section.md          |  2 +-
 pkgs/by-name/wa/waf/package.nix   | 12 ++++++++++--
 pkgs/by-name/wa/waf/setup-hook.sh |  3 +--
 3 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/doc/hooks/waf.section.md b/doc/hooks/waf.section.md
index b58887b6b647..437a98920790 100644
--- a/doc/hooks/waf.section.md
+++ b/doc/hooks/waf.section.md
@@ -14,7 +14,7 @@ The variables below are exclusive of `wafHook`.
 
 Location of the `waf` tool. It defaults to `./waf`, to honor software projects that include it directly inside their source trees.
 
-If `wafPath` doesn't exist, then `wafHook` will copy the `waf` provided from Nixpkgs to it.
+If the file pointed by `wafPath` doesn't exist, then `waf` provided by Nixpkgs will be used.
 
 #### `wafFlags` {#waf-flags}
 
diff --git a/pkgs/by-name/wa/waf/package.nix b/pkgs/by-name/wa/waf/package.nix
index 7a2e4298a0d8..bf0d1bb4922f 100644
--- a/pkgs/by-name/wa/waf/package.nix
+++ b/pkgs/by-name/wa/waf/package.nix
@@ -4,6 +4,7 @@
 , callPackage
 , ensureNewerSourcesForZipFilesHook
 , python3
+, makeWrapper
 # optional list of extra waf tools, e.g. `[ "doxygen" "pytest" ]`
 , extraTools ? []
 }:
@@ -22,6 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     ensureNewerSourcesForZipFilesHook
     python3
+    makeWrapper
   ];
 
   buildInputs = [
@@ -49,14 +51,20 @@ stdenv.mkDerivation (finalAttrs: {
 
     python waf-light build ${extraToolsList}
 
+    substituteInPlace waf \
+      --replace "w = test(i + '/lib/' + dirname)" \
+                "w = test('$out/${python3.sitePackages}')"
+
     runHook postBuild
   '';
 
   installPhase = ''
     runHook preInstall
 
-    install -D waf $out/bin/waf
-
+    install -D waf "$out"/bin/waf
+    wrapProgram "$out"/bin/waf --set PYTHONPATH "$out"/${python3.sitePackages}
+    mkdir -p "$out"/${python3.sitePackages}/
+    cp -r waflib "$out"/${python3.sitePackages}/
     runHook postInstall
   '';
 
diff --git a/pkgs/by-name/wa/waf/setup-hook.sh b/pkgs/by-name/wa/waf/setup-hook.sh
index 692341fb5a04..5d7c3dc61eda 100644
--- a/pkgs/by-name/wa/waf/setup-hook.sh
+++ b/pkgs/by-name/wa/waf/setup-hook.sh
@@ -4,8 +4,7 @@ wafConfigurePhase() {
     runHook preConfigure
 
     if ! [ -f "${wafPath:=./waf}" ]; then
-        echo "copying waf to $wafPath..."
-        cp @waf@/bin/waf "$wafPath"
+        wafPath="@waf@/bin/waf"
     fi
 
     if [ -z "${dontAddPrefix:-}" ] && [ -n "$prefix" ]; then
