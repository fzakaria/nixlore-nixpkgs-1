From: "Sirius902" <Sirius902@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zelda64recomp: init at 1.2.2
Date: Mon, 19 May 2025 06:41:23 +0000
Message-ID: <313013.c2889799149@nixpkgs.nixlore.dev>
In-Reply-To: <313013@nixpkgs.nixlore.dev>
References: <313013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313013#issuecomment-2889799149
X-GitHub-Login: Sirius902
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qubitnano Oops just realized `RecompModTool` requires `zip` and `unzip` (for `zip -T`) to be in `PATH` at runtime. This patch should do the trick! Tested it by building one of my mods and it worked.
```diff
diff --git a/pkgs/by-name/n6/n64recomp/package.nix b/pkgs/by-name/n6/n64recomp/package.nix
index c75586983..d172f0e3b 100644
--- a/pkgs/by-name/n6/n64recomp/package.nix
+++ b/pkgs/by-name/n6/n64recomp/package.nix
@@ -3,6 +3,9 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  zip,
+  unzip,
+  makeWrapper,
   installShellFiles,
 }:
 
@@ -22,6 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    makeWrapper
     installShellFiles
   ];
 
@@ -31,6 +35,10 @@ stdenv.mkDerivation (finalAttrs: {
     installBin {N64Recomp,RSPRecomp,RecompModTool}
     install -Dm644 -t $out/share/licenses/n64recomp ../LICENSE
 
+    wrapProgram $out/bin/RecompModTool \
+      --prefix PATH : ${zip}/bin \
+      --prefix PATH : ${unzip}/bin
+
     runHook postInstall
   '';
 

```
