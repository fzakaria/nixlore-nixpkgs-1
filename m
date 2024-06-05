From: "felixalbrigtsen" <felixalbrigtsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hashcat with CUDA is broken
Date: Wed, 05 Jun 2024 20:50:54 +0000
Message-ID: <310234.c2150941429@nixpkgs.nixlore.dev>
In-Reply-To: <310234@nixpkgs.nixlore.dev>
References: <310234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310234#issuecomment-2150941429
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it is the same problem that is seen and explained in  https://github.com/NixOS/nixpkgs/issues/272221#issuecomment-1848816792, and agree that only the stub driver is loaded. 
My computer with proper Nvidia drivers is unavailable at the moment, so I can't test it out right now, but I have some ideas:

Have you enabled the graphics drivers like described at https://nixos.wiki/wiki/Nvidia (or similar documentation for your type of graphics card), and does it seem to work in other applications that use the GPU? 

Does it work if you hard code that library path, something like the diff below?

```diff
diff --git a/pkgs/tools/security/hashcat/default.nix b/pkgs/tools/security/hashcat/default.nix
index 56399e61639e..9a239c0b7e3a 100644
--- a/pkgs/tools/security/hashcat/default.nix
+++ b/pkgs/tools/security/hashcat/default.nix
@@ -64,6 +64,7 @@ stdenv.mkDerivation rec {
       "${ocl-icd}/lib"
     ] ++ lib.optionals cudaSupport [
       "${cudaPackages.cudatoolkit}/lib"
+      "/run/opengl-driver/lib"
     ]);
   in ''
     wrapProgram $out/bin/hashcat \
```
