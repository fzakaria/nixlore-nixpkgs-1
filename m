From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia container toolkit does not work on Docker but works in Podman
Date: Thu, 05 Sep 2024 17:59:10 +0000
Message-ID: <337873.c2332332343@nixpkgs.nixlore.dev>
In-Reply-To: <337873@nixpkgs.nixlore.dev>
References: <337873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337873#issuecomment-2332332343
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce your problem with rootless docker. There are different problems arising here.

1. We are not setting `virtualisation.docker.rootless.daemon.settings.features.cdi = true`; automatically when you do `hardware.nvidia-container-toolkit.enable = true;`, as we are doing with `virtualisation.docker.daemon.settings.features.cdi = true`, but applicable when `virtualisation.docker.rootless.enable` is true.

This fixes the first part of the problem, in NixOS. I would be willing to open a PR to fix this problem, but this is when the second problem arises:

2. https://github.com/NVIDIA/nvidia-container-toolkit/issues/434

Rootless docker does not inspect `/etc/cdi` nor `/var/run/cdi`, and the daemon ignores the CDI spec dirs if set with `virtualisation.docker.rootless.daemon.settings.cdi-spec-dirs = ["/var/run/cdi/"];`. This requires more investigation.

On that issue, they also confirmed that writing the CDI spec to the user $HOME works: https://github.com/NVIDIA/nvidia-container-toolkit/issues/434#issuecomment-2034107220; if the generated CDI specs are under the user $HOME, and configured with `cdi-spec-dirs`, they will be loaded correctly.

I don't think we can port this logic to NixOS in a way that makes sense right now. However, rootless docker with Nvidia GPU and CDI seems very close. I'm going to keep an eye open for when it's possible to improve the situation on NixOS. Until that happens, I would ask you to use the non-rootless version or podman.

Thanks for raising awareness on this @chmanie and @benxiao, and thanks for the help looking into the issue :)
