From: =?utf-8?q?L=C3=A9ana_=E6=B1=9F?= <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ltex-ls-plus: add jvm option
Date: Fri, 21 Mar 2025 22:00:27 +0000
Message-ID: <391965.patch.5d7dcd162f9e@nixpkgs.nixlore.dev>
In-Reply-To: <391965@nixpkgs.nixlore.dev>
References: <391965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391965/commits/5d7dcd162f9e8b85f7b624a7b501cee65326f7bd
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lt/ltex-ls-plus/package.nix | 25 ++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/lt/ltex-ls-plus/package.nix b/pkgs/by-name/lt/ltex-ls-plus/package.nix
index 08b74fc4b9da..6bb2bccebb20 100644
--- a/pkgs/by-name/lt/ltex-ls-plus/package.nix
+++ b/pkgs/by-name/lt/ltex-ls-plus/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   makeBinaryWrapper,
   jre_headless,
+  jvmOptions ? [ ],
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -17,18 +18,22 @@ stdenvNoCC.mkDerivation rec {
 
   nativeBuildInputs = [ makeBinaryWrapper ];
 
-  installPhase = ''
-    runHook preInstall
+  installPhase =
+    let
+      java_opts = lib.optionalString (jvmOptions != [ ]) ''--set JAVA_OPTS "${toString jvmOptions}"'';
+    in
+    ''
+      runHook preInstall
 
-    mkdir -p $out
-    cp -rfv bin/ lib/ $out
-    rm -fv $out/bin/.lsp-cli.json $out/bin/*.bat
-    for file in $out/bin/{ltex-ls-plus,ltex-cli-plus}; do
-      wrapProgram $file --set JAVA_HOME "${jre_headless}"
-    done
+      mkdir -p $out
+      cp -rfv bin/ lib/ $out
+      rm -fv $out/bin/.lsp-cli.json $out/bin/*.bat
+      for file in $out/bin/{ltex-ls-plus,ltex-cli-plus}; do
+        wrapProgram $file --set JAVA_HOME "${jre_headless}" ${java_opts}
+      done
 
-    runHook postInstall
-  '';
+      runHook postInstall
+    '';
 
   meta =
     let
