From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima-bin: Fix completion generation
Date: Tue, 20 Aug 2024 08:38:34 +0000
Message-ID: <331782.c2298299012@nixpkgs.nixlore.dev>
In-Reply-To: <331782@nixpkgs.nixlore.dev>
References: <331782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331782#issuecomment-2298299012
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@YorikSar I found another way to manually patch the binary following the manual steps here: https://nixos.wiki/wiki/Packaging/Binaries.

Basically, we go back to `stdenv.mkDerivation` so that we get a $CC, then patch the binary with `patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/bin/limactl` and remove the custom `fixupPhase` again. I also remove `chmod +x $out/bin/limactl` because it is not needed. Could you apply these changes?

Here is the diff:
```diff
diff --git a/pkgs/applications/virtualization/lima/bin.nix b/pkgs/applications/virtualization/lima/bin.nix
index fa94db5e1169..897cbac237de 100644
--- a/pkgs/applications/virtualization/lima/bin.nix
+++ b/pkgs/applications/virtualization/lima/bin.nix
@@ -1,4 +1,4 @@
-{ stdenvNoCC
+{ stdenv
 , lib
 , fetchurl
 , writeScript
@@ -37,38 +37,31 @@ let
     };
   };
 in
-stdenvNoCC.mkDerivation {
+stdenv.mkDerivation {
   inherit version;
   pname = "lima";
   src = fetchurl {
-    inherit (dist.${stdenvNoCC.hostPlatform.system} or
-      (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}")) url sha256;
+    inherit (dist.${stdenv.hostPlatform.system} or
+      (throw "Unsupported system: ${stdenv.hostPlatform.system}")) url sha256;
   };
 
   sourceRoot = ".";
 
   nativeBuildInputs = [ makeBinaryWrapper installShellFiles ]
-    ++ lib.optionals stdenvNoCC.isLinux [ autoPatchelfHook ];
+    ++ lib.optionals stdenv.isLinux [ autoPatchelfHook ];
 
   installPhase = ''
     runHook preInstall
     mkdir -p $out
     cp -r bin share $out
-    chmod +x $out/bin/limactl
+    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/bin/limactl
     wrapProgram $out/bin/limactl \
       --prefix PATH : ${lib.makeBinPath [ qemu ]}
-    runHook postInstall
-  '';
-
-  fixupPhase = ''
-    runHook preFixup
-    runHook postFixup
-    # the shell completion only works with a patched $out/bin/limactl and so
-    # needs to run after the autoPatchelfHook is executed in postFixup.
     installShellCompletion --cmd limactl \
       --bash <($out/bin/limactl completion bash) \
       --fish <($out/bin/limactl completion fish) \
       --zsh <($out/bin/limactl completion zsh)
+    runHook postInstall
   '';
 
   doInstallCheck = true;
@@ -79,7 +72,7 @@ stdenvNoCC.mkDerivation {
 
   # Stripping removes entitlements of the binary on Darwin making it non-operational.
   # Therefore, disable stripping on Darwin.
-  dontStrip = stdenvNoCC.isDarwin;
+  dontStrip = stdenv.isDarwin;
 
   passthru.updateScript =
     let
```
