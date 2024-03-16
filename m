From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apptainer: unbreak --nv (userns+nvliblist.conf variant)
Date: Sat, 16 Mar 2024 20:25:52 +0000
Message-ID: <280076.c2002119589@nixpkgs.nixlore.dev>
In-Reply-To: <280076@nixpkgs.nixlore.dev>
References: <280076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280076#issuecomment-2002119589
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this change caused the eval failure as:
```
$ nix build --no-link -f. apptainer.gpuChecks.saxpy
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'run-apptainer-cuda-saxpy'
         whose name attribute is located at /home/slyfox/dev/git/nixpkgs-master/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'nativeBuildInputs' of derivation 'run-apptainer-cuda-saxpy'
         at /home/slyfox/dev/git/nixpkgs-master/pkgs/stdenv/generic/make-derivation.nix:375:7:
          374|       depsBuildBuild              = elemAt (elemAt dependencies 0) 0;
          375|       nativeBuildInputs           = elemAt (elemAt dependencies 0) 1;
             |       ^
          376|       depsBuildTarget             = elemAt (elemAt dependencies 0) 2;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'image-saxpy' missing
       at /home/slyfox/dev/git/nixpkgs-master/pkgs/applications/virtualization/singularity/generic.nix:303:72:
          302|                 ''
          303|                   ${lib.getExe finalAttrs.finalPackage} exec --nv $@ ${finalAttrs.passthru.tests.image-saxpy} saxpy
             |                                                                        ^
          304|                 '';
```
