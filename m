From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sauce-connect: 4.9.1 -> 5.2.2
Date: Thu, 27 Feb 2025 15:20:18 +0000
Message-ID: <385575.patch.407015698a25@nixpkgs.nixlore.dev>
In-Reply-To: <385575@nixpkgs.nixlore.dev>
References: <385575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385575/commits/407015698a25267a09808e88d7bf472fb68c8080
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/sauce-connect/default.nix           | 54 +++++++++++++------
 1 file changed, 38 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/tools/sauce-connect/default.nix b/pkgs/development/tools/sauce-connect/default.nix
index 576275d8bf19..3e550fa0aa8c 100644
--- a/pkgs/development/tools/sauce-connect/default.nix
+++ b/pkgs/development/tools/sauce-connect/default.nix
@@ -4,21 +4,26 @@
   fetchurl,
   zlib,
   unzip,
+  installShellFiles,
 }:
 
 stdenv.mkDerivation rec {
   pname = "sauce-connect";
-  version = "4.9.1";
+  version = "5.2.2";
 
   passthru = {
     sources = {
       x86_64-linux = fetchurl {
-        url = "https://saucelabs.com/downloads/sc-${version}-linux.tar.gz";
-        hash = "sha256-S3vzng6b0giB6Zceaxi62pQOEHysIR/vVQmswkEZ0/M=";
+        url = "https://saucelabs.com/downloads/sauce-connect/${version}/sauce-connect-${version}_linux.x86_64.tar.gz";
+        hash = "sha256-JyQkXp7/jrgWEKNPHUw/exXc5nqjejHWsy3IiEJ5gqU=";
+      };
+      aarch64-linux = fetchurl {
+        url = "https://saucelabs.com/downloads/sauce-connect/${version}/sauce-connect-${version}_linux.aarch64.tar.gz";
+        hash = "sha256-8EZjqid4/r2p8jZxQiI1x1IyDFXHwWDbmCOVXdnmmgs=";
       };
       x86_64-darwin = fetchurl {
-        url = "https://saucelabs.com/downloads/sc-${version}-osx.zip";
-        hash = "sha256-6tJayqo+p7PMz8M651ikHz6tEjGjRIffOqQBchkpW5Q=";
+        url = "https://saucelabs.com/downloads/sauce-connect/${version}/sauce-connect-${version}_darwin.all.zip";
+        hash = "sha256-E4S7hbLSnRd5M/yOiUyPasYNg7ZmQ10S6fyn9Qs1BFk=";
       };
       aarch64-darwin = passthru.sources.x86_64-darwin;
     };
@@ -29,28 +34,45 @@ stdenv.mkDerivation rec {
     passthru.sources.${stdenv.hostPlatform.system}
       or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
-  nativeBuildInputs = [ unzip ];
+  unpackPhase = ''
+    runHook preUnpack
+
+    mkdir source
+    ${lib.optionalString stdenv.hostPlatform.isLinux "tar -zxvf $src -C source"}
+    ${lib.optionalString stdenv.hostPlatform.isDarwin "unzip $src -d source"}
 
-  patchPhase = lib.optionalString stdenv.hostPlatform.isLinux ''
-    patchelf \
-      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-      --set-rpath "$out/lib:${lib.makeLibraryPath [ zlib ]}" \
-      bin/sc
+    runHook postUnpack
   '';
 
+  sourceRoot = "source";
+
+  nativeBuildInputs = [
+    unzip
+    installShellFiles
+  ];
+
   installPhase = ''
-    mkdir -p $out
-    cp -r * $out
+    runHook preInstall
+
+    install -Dm755 sc $out/bin/sc
+    installShellCompletion --bash --name sc.bash completions/sc.bash
+    installShellCompletion --fish --name sc.fish completions/sc.fish
+    installShellCompletion --zsh --name _sc completions/sc.zsh
+    install -Dm644 LICENSE $out/share/licenses/sauce-connect/LICENSE
+    install -Dm644 LICENSE.3RD_PARTY $out/share/licenses/sauce-connect/LICENSE.3RD_PARTY
+    install -Dm644 sauce-connect.yaml $out/etc/sauce-connect.yaml
+
+    runHook postInstall
   '';
 
   dontStrip = true;
 
-  meta = with lib; {
+  meta = {
     description = "Secure tunneling app for executing tests securely when testing behind firewalls";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = licenses.unfree;
+    license = lib.licenses.unfree;
     homepage = "https://docs.saucelabs.com/reference/sauce-connect/";
-    maintainers = with maintainers; [ offline ];
+    maintainers = with lib.maintainers; [ offline ];
     platforms = builtins.attrNames passthru.sources;
   };
 }
