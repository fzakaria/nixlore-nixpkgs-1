From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jotta-cli: 0.15.107955 -> 0.16.129390
Date: Sat, 08 Mar 2025 13:05:25 +0000
Message-ID: <388203.patch.eb64988985b9@nixpkgs.nixlore.dev>
In-Reply-To: <388203@nixpkgs.nixlore.dev>
References: <388203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388203/commits/eb64988985b9aaac6198159368a4a48a49d8a793
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/jotta-cli/package.nix | 43 +++++++++++++++------------
 1 file changed, 24 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/jo/jotta-cli/package.nix b/pkgs/by-name/jo/jotta-cli/package.nix
index 62561c3e2665..09950acb871f 100644
--- a/pkgs/by-name/jo/jotta-cli/package.nix
+++ b/pkgs/by-name/jo/jotta-cli/package.nix
@@ -3,40 +3,45 @@
   stdenv,
   fetchzip,
   nixosTests,
+  installShellFiles,
 }:
 
-let
-  arch = "amd64";
-in
 stdenv.mkDerivation rec {
   pname = "jotta-cli";
-  version = "0.15.107955";
+  version = "0.16.129390";
+
   src = fetchzip {
-    url = "https://repo.jotta.us/archives/linux/${arch}/jotta-cli-${version}_linux_${arch}.tar.gz";
-    sha256 = "sha256-qCG3yi0ACmqOnn+gaCN8GedciUobpOww50Kz5AdknqU=";
+    url = "https://repo.jotta.us/archives/linux/amd64/jotta-cli-${version}_linux_amd64.tar.gz";
+    hash = "sha256-iw8OZ6clpK+CnBFNK5jOSGQ3ReU4pnOQSJFE2LTJNxE=";
     stripRoot = false;
   };
 
-  installPhase = ''
-    install -D usr/bin/jotta-cli usr/bin/jottad -t $out/bin/
-    mkdir -p $out/share/bash-completion/completions
-  '';
+  nativeBuildInputs = [ installShellFiles ];
+
+  installPhase =
+    ''
+      runHook preInstall
+
+      install -Dm0755 usr/bin/jotta-cli usr/bin/jottad -t $out/bin/
 
-  postFixup = ''
-    patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) $out/bin/jotta-cli
-    patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) $out/bin/jottad
-    $out/bin/jotta-cli completion bash > $out/share/bash-completion/completions/jotta-cli.bash
-  '';
+      runHook postInstall
+    ''
+    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd jotta-cli \
+        --bash <($out/bin/jotta-cli completion bash) \
+        --fish <($out/bin/jotta-cli completion fish) \
+        --zsh <($out/bin/jotta-cli completion zsh)
+    '';
 
   passthru.tests = { inherit (nixosTests) jotta-cli; };
 
-  meta = with lib; {
+  meta = {
     description = "Jottacloud CLI";
     homepage = "https://www.jottacloud.com/";
     downloadPage = "https://repo.jotta.us/archives/linux/";
-    maintainers = with maintainers; [ evenbrenden ];
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.unfree;
+    maintainers = with lib.maintainers; [ evenbrenden ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
     platforms = [ "x86_64-linux" ];
   };
 }
