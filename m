From: "jgus" <jgus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: nvidia container runtime (`--gpus all`) broken on NixOS 25.05
Date: Wed, 03 Dec 2025 16:36:54 +0000
Message-ID: <419597.c3607752611@nixpkgs.nixlore.dev>
In-Reply-To: <419597@nixpkgs.nixlore.dev>
References: <419597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419597#issuecomment-3607752611
X-GitHub-Login: jgus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > and I do have hardware.nvidia-container-toolkit.enable set. Should that be _un_deprecated now?
> 
> [@jgus](https://github.com/jgus) `hardware.nvidia-container-toolkit.enable` allows to use `--device=nvidia.com/gpu=all` and specific devices. `virtualisation.docker.enableNvidia` and `virtualisation.podman.enableNvidia` enable the `--gpus` flag, but they are the old version of referring to GPU's; CDI (`--device` with `hardware.nvidia-container-toolkit.enable`) is the preferred option as it allows not only to forward GPU's to containers, but any kind of hardware.

I understand all this; my question was more about the deprecation message specifically. Given that there are legitimate uses of `--gpus` (which is the whole point of this issue, right?) it seems like `virtualisation.docker.enableNvidia` shouldn't be deprecated, if it's needed for those use cases, and the deprecation warning should be removed?

> @jgus Just tried and the segfault is still there when using --gpus, even with https://github.com/NixOS/nixpkgs/pull/467116... I'll try to check when I have some time.

Thank you!
