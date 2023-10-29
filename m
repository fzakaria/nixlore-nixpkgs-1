From: "Glenn Pratt" <gpratt@akamai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pulumi: fixup build (missing libgcc_s.so)
Date: Sun, 29 Oct 2023 22:26:37 +0000
Message-ID: <264248.patch.115420c4e590@nixpkgs.nixlore.dev>
In-Reply-To: <264248@nixpkgs.nixlore.dev>
References: <264248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264248/commits/115420c4e59044ecaafdc127bf804920a4a9c08b
X-GitHub-Login: glennpratt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pulumi/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/admin/pulumi/default.nix b/pkgs/tools/admin/pulumi/default.nix
index 3aa9e58985c5..83720e2fa82b 100644
--- a/pkgs/tools/admin/pulumi/default.nix
+++ b/pkgs/tools/admin/pulumi/default.nix
@@ -32,8 +32,6 @@ buildGoModule rec {
 
   sourceRoot = "${src.name}/pkg";
 
-  nativeBuildInputs = [ installShellFiles ];
-
   # Bundle release metadata
   ldflags = [
     # Omit the symbol table and debug information.
@@ -107,13 +105,20 @@ buildGoModule rec {
     PULUMI_SKIP_UPDATE_CHECK=1 $out/bin/pulumi version | grep v${version} > /dev/null
   '';
 
-  postInstall = ''
+  installPhase = ''
+    install -D -t $out/bin/ *
+  '' + lib.optionalString stdenv.isLinux ''
+    wrapProgram $out/bin/pulumi --set LD_LIBRARY_PATH "${stdenv.cc.cc.lib}/lib"
+  '' + ''
     installShellCompletion --cmd pulumi \
       --bash <($out/bin/pulumi gen-completion bash) \
       --fish <($out/bin/pulumi gen-completion fish) \
       --zsh  <($out/bin/pulumi gen-completion zsh)
   '';
 
+  nativeBuildInputs = [ installShellFiles ] ++ lib.optionals stdenv.isLinux [ autoPatchelfHook makeWrapper ];
+  buildInputs = [ stdenv.cc.cc.libgcc or null ];
+
   passthru = {
     pkgs = pulumiPackages;
     withPackages = f: runCommand "${pulumi.name}-with-packages"
