From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchWithRocm: fix build
Date: Sun, 24 Mar 2024 16:20:57 +0000
Message-ID: <298609.c2016859392@nixpkgs.nixlore.dev>
In-Reply-To: <298609@nixpkgs.nixlore.dev>
References: <298609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298609#issuecomment-2016859392
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried switching back to `rcomPackages_5`, and that succeeds at building `torch`, but my runtime test of running nanoGPT with `nix develop` fails at runtime:
```
 (Triggered internally at /build/source/aten/src/ATen/native/transformers/hip/sdp_utils.cpp:320.)
  return node.target(*args, **kwargs)
/tmp/nix-shell.XPsinF/tmpqculhp7v/main.c:2:10: fatal error: hip/hip_runtime.h: No such file or directory
    2 | #include <hip/hip_runtime.h>
      |          ^~~~~~~~~~~~~~~~~~~
compilation terminated.
/tmp/nix-shell.XPsinF/tmpdyfzmrqg/main.c:2:10: fatal error: hip/hip_runtime.h: No such file or directory
    2 | #include <hip/hip_runtime.h>
      |          ^~~~~~~~~~~~~~~~~~~
compilation terminated.
```
I can fix this like so (not sure if it should be in `torchWithRocm` or downstream:
```
propagatedBuildInputs = [ pkgs.rocmPackages_5.hip-common ];
```
But, then it's complaining about not finding `hip/hip_version.h`, ~and that file is there on the master branch of https://github.com/rocm/hip, but~ not in the version tagged as 5.7.1 tag.

At the same time it does not seem like upstream torch supports ROCm 6.0 already.
