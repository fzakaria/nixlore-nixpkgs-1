From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: fix cross-compilation
Date: Thu, 09 Nov 2023 08:18:00 +0000
Message-ID: <261215.c1803350545@nixpkgs.nixlore.dev>
In-Reply-To: <261215@nixpkgs.nixlore.dev>
References: <261215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261215#issuecomment-1803350545
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed that cross compilation is currently broken. Confirmed that this PR fixes the problem.

I'm not sure what the problem actually is, or why this fixes it. The `targetPackages` available in `makeShellWrapper` contains `__raw`, which is the case that produces the error. I don't know what this means.

Maybe something to do with referencing the `nativeBuildInputs` in the `overrideModAttrs` section is interacting badly with the splicing stuff.

This is a simpler fix, in that it avoids redefining the `nativeBuildInputs` of `buildGoModule`:
```
diff --git a/pkgs/servers/misc/navidrome/default.nix b/pkgs/servers/misc/navidrome/default.nix
index 732f145cc5a0..4509ac1a95cd 100644
--- a/pkgs/servers/misc/navidrome/default.nix
+++ b/pkgs/servers/misc/navidrome/default.nix
@@ -1,4 +1,5 @@
 { buildGoModule
+, buildPackages
 , fetchFromGitHub
 , fetchNpmDeps
 , lib
@@ -37,7 +38,7 @@ buildGoModule rec {
   };
 
   nativeBuildInputs = [
-    makeWrapper
+    buildPackages.makeWrapper
     nodejs
     npmHooks.npmConfigHook
     pkg-config
```
