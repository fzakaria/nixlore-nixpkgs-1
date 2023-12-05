From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apptainer: 1.2.4 -> 1.2.5
Date: Tue, 05 Dec 2023 11:30:28 +0000
Message-ID: <269324.c1840573049@nixpkgs.nixlore.dev>
In-Reply-To: <269324@nixpkgs.nixlore.dev>
References: <269324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269324#issuecomment-1840573049
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for providing me with this excellent snippet! I executed the following version without issues:
```shell
#!/usr/bin/env bash
set -eu -o pipefail

FLAKE_URL=github:NixOS/nixpkgs/backport-269324-to-release-23.11
IMAGE="$(nix build -L "$FLAKE_URL"#singularity.passthru.tests.image-hello-cowsay --print-out-paths)"
nix run "$FLAKE_URL"#singularity exec "$IMAGE" hello \
  | nix run "$FLAKE_URL"#singularity exec "$IMAGE" **cowsay**
```
Here is the output:
```txt
INFO:    Converting SIF file to temporary sandbox...
INFO:    Converting SIF file to temporary sandbox...
WARNING: passwd file doesn't exist in container, not updating
WARNING: group file doesn't exist in container, not updating
WARNING: passwd file doesn't exist in container, not updating
WARNING: group file doesn't exist in container, not updating
INFO:    Cleaning up image...
perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
	LANGUAGE = (unset),
	LC_ALL = (unset),
	LC_TERMINAL = "iTerm2",
	LC_CTYPE = "UTF-8",
	LANG = "en_US.UTF-8"
    are supported and installed on your system.
perl: warning: Falling back to the standard locale ("C").
 _______________
< Hello, world! >
 ---------------
        \   ^__^
         \  (oo)\_______
            (__)\       )\/\
                ||----w |
                ||     ||
INFO:    Cleaning up image...
```
I also rebuilt my system configuration using `nixpkgs.url = "github:nixos/nixpkgs/backport-269324-to-release-23.11";` in my flake. It worked without any issues as well and the GPU is working as expected:
```console
$ apptainer run --nv docker://pytorch/pytorch python -c "import torch; print(torch.cuda.is_available())"
INFO:    Using cached SIF image
INFO:    gocryptfs not found, will not be able to use gocryptfs
True
```
