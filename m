From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Sage: Fix on Darwin
Date: Sun, 08 Sep 2024 11:47:56 +0000
Message-ID: <264126.c2336655114@nixpkgs.nixlore.dev>
In-Reply-To: <264126@nixpkgs.nixlore.dev>
References: <264126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264126#issuecomment-2336655114
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also not urgent, just for your information: Sage Maxima built OK on staging-next, so it seems like it was just an intermittent failure. But Singular is failing with

```
**** Error: while running example drawNewtonSubdivision from d2t_singular/tropical_lib.doc:665.
Call: '../Singular/Singular  -teqr12345678 --no-rc ./examples/drawNewtonSubdivision.sing > ./examples/drawNewtonSubdivision.res'
make[4]: *** [Makefile-docbuild:180: d2t_singular/tropical_lib.tex] Error 1

**** Error: non-zero exit status of system call: 'make -f Makefile-docbuild  --no-print-directory -s TAG='-tag gfan' VERBOSE=1 ./d2t_singular/tropical_lib.tex': Inappropriate ioctl for device
```

This seems less likely to be an intermittent failure, but perhaps we should wait for a rebuild. See https://hydra.nixos.org/build/271681864 for details.
