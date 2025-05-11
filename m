From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc: missing standard library documentation
Date: Sun, 11 May 2025 09:45:12 +0000
Message-ID: <405914.c2869659463@nixpkgs.nixlore.dev>
In-Reply-To: <405914@nixpkgs.nixlore.dev>
References: <405914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405914#issuecomment-2869659463
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moving the `targetPlatform`'s triple to the end of the target list makes the install step use its docs (instead of the bpf target docs):

```diff
diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index 263feaa61704..660db1ba32a9 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -153,11 +153,8 @@ stdenv.mkDerivation (finalAttrs: {
       # std is built for all platforms in --target.
       "--target=${
         concatStringsSep "," (
-          [
-            stdenv.targetPlatform.rust.rustcTargetSpec
-          ]
           # Other targets that don't need any extra dependencies to build.
-          ++ optionals (!fastCross) [
+          optionals (!fastCross) [
             "wasm32-unknown-unknown"
             "wasm32v1-none"
             "bpfel-unknown-none"
@@ -175,6 +172,9 @@ stdenv.mkDerivation (finalAttrs: {
           ++ optionals (stdenv.hostPlatform != stdenv.targetPlatform && !fastCross) [
             stdenv.hostPlatform.rust.rustcTargetSpec
           ]
+          ++ [
+            stdenv.targetPlatform.rust.rustcTargetSpec
+          ]
         )
       }"
 ```

As we use the install step from upstream's Makefile (and thus deeper down, upstream's `boostrap.py installl` scripts), I think this merits an upstream bug report. I'm not sure what the correct behavior _should_ be for upstream, so I _hope_ this will start a bit of discussion upstream with a satisfactory outcome for all parties. Until then, the best we can do is move the `targetPlatform`'s triple to the end of the list because at least for nixpkgs, this is what end users would most likely expect to receive when building `rustc.doc`.
