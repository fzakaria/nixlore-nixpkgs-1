From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CDI: Add `mount-nvidia-binaries` and `mount-nvidia-docker-1-directories` options
Date: Sun, 17 Mar 2024 22:08:45 +0000
Message-ID: <290979.c2002633764@nixpkgs.nixlore.dev>
In-Reply-To: <290979@nixpkgs.nixlore.dev>
References: <290979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290979#issuecomment-2002633764
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi and thanks! I'll just drop the comments:

> I was weighing adding a list of mounts exposed to users, but I think it's better to wait for the use case to show up.

1. Having to repeat the fairly long names of the boolean flags in all of `cdi-generate.nix`, `callPackage ./cdi-generate.nix`, and in `options` is, to my thinking, a use-case. I think the simplest `cdi-generate` you can make is the one parameterized by `mounts :: List { hostPath, containerPath }` (I'd also consider making it an attrset `containerPath => { hostPath, containerPath` }` because attrsets are easier to override). Then the only file "aware" of `mount-nvidia-docker-1-directories` would be the module itself, and it's there you'd derive  `mounts` from the booleans.
2. We still haven't got an escape hatch. IMO we must have one so it doesn't take a PR to nixpkgs to unbreak things. Moving `mounts` into an option is the obvious candidate

> By default they are enabled so that users that enable virtualisation.containers.cdi.dynamic.nvidia.enable have a very complete experience out of the box

1. The executables... Iirc `nvidia-ctk cdi generate` mounts them too. Seems excessive, because `PATH` should be enough, but also I think the executables have a smaller potential for breaking unrelated stuff when compared to shared libraries.
2. I still think we should not mount `{,/usr/}lib`, this is just such an odd side-effect. Instead we should verify that the hook generates a valid ld.so cache

> Regarding closureinfo, do you think I can handle that on this PR, or would you prefer to tackle that on a specific PR?

A separate PR and I also realized that `closureinfo` was maybe not the best pointer. We'll need `referencesByPopularity` or https://github.com/NixOS/nixpkgs/pull/178717
