From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cup-docker{,-noserver}: init at 3.4.0
Date: Thu, 10 Jul 2025 17:11:07 +0000
Message-ID: <412710.rc2198271249@nixpkgs.nixlore.dev>
In-Reply-To: <412710.rc2196302440@nixpkgs.nixlore.dev>
References: <412710@nixpkgs.nixlore.dev> <412710.rc2196302440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412710#discussion_r2198271249
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cup-docker/package.nix b/pkgs/by-name/cu/cup-docker/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +  passthru = {
> +    inherit web;
> +    updateScript = nix-update-script {
> +      extraArgs = [
> +        "--subpackage"
> +        "web"
> +      ];

No, I stand by this. This will not update your web FOD. `nix-update` is not able to update arbitrary `outputHash` in FODs like this. It's literally not implemented. See <https://github.com/Mic92/nix-update/issues/163>. This isn't `npmDeps`/`npmDepsHash`.

Consider the following example updating this package from 3.2.3 to 3.4.0 (the version from this init PR):
```diff
diff --git a/pkgs/by-name/cu/cup-docker/package.nix b/pkgs/by-name/cu/cup-docker/package.nix
index db44b6a69986..69c4cb8c730e 100644
--- a/pkgs/by-name/cu/cup-docker/package.nix
+++ b/pkgs/by-name/cu/cup-docker/package.nix
@@ -10,12 +10,12 @@
 }:
 let
   pname = "cup-docker";
-  version = "3.4.0";
+  version = "3.2.3";
   src = fetchFromGitHub {
     owner = "sergi0g";
     repo = "cup";
     tag = "v${version}";
-    hash = "sha256-ciH3t2L2eJhk1+JXTqEJSuHve8OuVod7AuQ3iFWmKRE=";
+    hash = "sha256-+z744Jeyh/1SGb3EeoI2bk3cfpkBIo2sczf2Ltv9JZ4=";
   };
   web = stdenvNoCC.mkDerivation (finalAttrs: {
     pname = "${pname}-web";
@@ -47,7 +47,7 @@ let
       cp -R ./dist $out
       runHook postInstall
     '';
-    outputHash = "sha256-Ac1PJYmTQv9XrmhmF1p77vdXh8252hz0CUKxJA+VQR4=";
+    outputHash = "sha256-Ks4mNhMraeFtHYuV10IslkOgapkePaGdG5zJz9d8g0I=";
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
   });
@@ -59,7 +59,7 @@ rustPlatform.buildRustPackage {
     pname
     ;
 
-  cargoHash = "sha256-L9zugOwlPwpdtjV87dT1PH7FAMJYHYFuvfyOfPe5b2k=";
+  cargoHash = "sha256-xzQfyBRXf5hANW8qNyKPiGldi3a7MXqWA0bDBovJrVk=";
 
   buildNoDefaultFeatures = true;
   buildFeatures =
```
```bash
# nix-shell maintainers/scripts/update.nix --argstr package cup-docker
Going to be running update for following packages:
 - cup-docker-3.2.3

Press Enter key to continue...

Running update for:
Enqueuing group of 1 packages
 - cup-docker-3.2.3: UPDATING ...
 - cup-docker-3.2.3: DONE.

Packages updated!
```
which results in
```diff
diff --git a/pkgs/by-name/cu/cup-docker/package.nix b/pkgs/by-name/cu/cup-docker/package.nix
index 69c4cb8c730e..8d488957e3c6 100644
--- a/pkgs/by-name/cu/cup-docker/package.nix
+++ b/pkgs/by-name/cu/cup-docker/package.nix
@@ -10,12 +10,12 @@
 }:
 let
   pname = "cup-docker";
-  version = "3.2.3";
+  version = "3.4.0";
   src = fetchFromGitHub {
     owner = "sergi0g";
     repo = "cup";
     tag = "v${version}";
-    hash = "sha256-+z744Jeyh/1SGb3EeoI2bk3cfpkBIo2sczf2Ltv9JZ4=";
+    hash = "sha256-ciH3t2L2eJhk1+JXTqEJSuHve8OuVod7AuQ3iFWmKRE=";
   };
   web = stdenvNoCC.mkDerivation (finalAttrs: {
     pname = "${pname}-web";
@@ -59,7 +59,7 @@ rustPlatform.buildRustPackage {
     pname
     ;
 
-  cargoHash = "sha256-xzQfyBRXf5hANW8qNyKPiGldi3a7MXqWA0bDBovJrVk=";
+  cargoHash = "sha256-L9zugOwlPwpdtjV87dT1PH7FAMJYHYFuvfyOfPe5b2k=";
 
   buildNoDefaultFeatures = true;
   buildFeatures =
```
Note how `outputHash` did not change?
```bash
# nix-build -A cup-docker.web
this derivation will be built:
  /nix/store/whrcr4l5qlii1z45g36z4r6qzawg7vz2-cup-docker-web-3.4.0.drv
building '/nix/store/whrcr4l5qlii1z45g36z4r6qzawg7vz2-cup-docker-web-3.4.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/2b5i5i1gd4ypxrwidf25zxdkxca4ac58-source
source root is source/web
Running phase: patchPhase
[...]
patching script interpreter paths in /nix/store/g36fbnfxjbjih3vbqfwn02cp5dk6abpn-cup-docker-web-3.4.0
error: hash mismatch in fixed-output derivation '/nix/store/whrcr4l5qlii1z45g36z4r6qzawg7vz2-cup-docker-web-3.4.0.drv':
           likely URL: (unknown)
            specified: sha256-Ks4mNhMraeFtHYuV10IslkOgapkePaGdG5zJz9d8g0I=
                  got: sha256-Ac1PJYmTQv9XrmhmF1p77vdXh8252hz0CUKxJA+VQR4=
        expected path: /nix/store/g36fbnfxjbjih3vbqfwn02cp5dk6abpn-cup-docker-web-3.4.0
             got path: /nix/store/l1b9ngw1pq208mhg0a1p5xw6kgs1vmzv-cup-docker-web-3.4.0
```
