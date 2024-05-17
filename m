From: "volfyd" <volfyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama 0.1.31 -> 0.1.33
Date: Fri, 17 May 2024 21:08:48 +0000
Message-ID: <309330.c2118386295@nixpkgs.nixlore.dev>
In-Reply-To: <309330@nixpkgs.nixlore.dev>
References: <309330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309330#issuecomment-2118386295
X-GitHub-Login: volfyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing to note. If I make the check (the check for hipblas and rocblas in the same directory) less strict, to only require that rocblas is found, then ollama appears to work with the graphics card.

```
diff --git a/pkgs/tools/misc/ollama/default.nix b/pkgs/tools/misc/ollama/default.nix
index 861f0901ea88..66aef69cd10e 100644
--- a/pkgs/tools/misc/ollama/default.nix
+++ b/pkgs/tools/misc/ollama/default.nix
@@ -24,7 +24,7 @@
 
 , config
   # one of `[ null false "rocm" "cuda" ]`
-, acceleration ? null
+, acceleration ? "rocm"
 }:
 
 let
@@ -106,24 +106,8 @@ let
 
   runtimeLibs = lib.optionals enableRocm [
     rocmPackages.rocm-smi
-    rocmPackages.clr.icd #following for GPU AI acceleration
-    rocmPackages.clr
     rocmPackages.hipblas
     rocmPackages.rocblas
-
-    rocmPackages.rocsolver
-    rocmPackages.rocm-comgr
-    rocmPackages.rocm-runtime
-    rocmPackages.rocsparse
-
-    # unnecessary for OLLAMA ?
-    pkgs.amdvlk
-    pkgs.rocm-opencl-icd #gaming?
-    pkgs.rocm-opencl-runtime #gaming?
-    pkgs.libva #some hardware acceleration for stuff like OBS
-    pkgs.vaapiVdpau
-    pkgs.libvdpau-va-gl
-
   ] ++ lib.optionals enableCuda [
     linuxPackages.nvidia_x11
   ];
@@ -187,6 +171,7 @@ goBuild ((lib.optionalAttrs enableRocm {
   postPatch = ''
     # replace inaccurate version number with actual release version
     substituteInPlace version/version.go --replace-fail 0.0.0 '${version}'
+    substituteInPlace gpu/amd_linux.go --replace-fail '"libhipblas.so.2*", "rocblas"' '"rocblas"'
   '';
   preBuild = ''
     # disable uses of `git`, since nix removes the git directory
```

ollama does not appear to explicitly load hipblas at runtime (but it does use it at build time) so I think the check in the code is just overly strict.
