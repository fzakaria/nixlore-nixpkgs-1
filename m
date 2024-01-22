From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `magma` build failure on x86_64-linux as of `921fb331`
Date: Mon, 22 Jan 2024 02:23:15 +0000
Message-ID: <281656.c1902931289@nixpkgs.nixlore.dev>
In-Reply-To: <281656@nixpkgs.nixlore.dev>
References: <281656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281656#issuecomment-1902931289
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both of the following overlays fixed the problem:
Specify the fortran name mangling convention
```
        (final: prev: {
          magma = prev.magma.overrideAttrs (oldAttrs: {
            cmakeFlags = oldAttrs.cmakeFlags ++ [
              "-DCMAKE_C_FLAGS=-DADD_"
              "-DCMAKE_CXX_FLAGS=-DADD_"
              "-DFORTRAN_CONVENTION:STRING=-DADD_"
            ];
          });
        })
```
To explain this, in CMakeLists.txt, we see that if USE_FORTRAN=off then the FORTRAN_CONVENTIONS flag is set and also copied to C_FLAGS and CXX_FLAGS.  FORTRAN_CONVENTIONS is copied outside of this block into the NVCC_FLAGS, and DEVCCFLAGS (which can't otherwise be set), so all three flags are necessary if we use the default of USE_FORTRAN=on.

Disable fortran in magma
```
        (final: prev: {
          magma = prev.magma.overrideAttrs (oldAttrs: {
            cmakeFlags = oldAttrs.cmakeFlags ++ [ "-DUSE_FORTRAN=off" ];
          });
        })
```
