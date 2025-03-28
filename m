From: "darkylein" <darkylein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lact: init module
Date: Fri, 28 Mar 2025 14:18:43 +0000
Message-ID: <338059.c2761502069@nixpkgs.nixlore.dev>
In-Reply-To: <338059@nixpkgs.nixlore.dev>
References: <338059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338059#issuecomment-2761502069
X-GitHub-Login: darkylein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to LACT's strict requirement of integer keys for the sub values of curve, gpu_clock_offsets and mem_clock_offsets, simply using pkgs.formats.yaml will make the LACT daemon crash if these values are used, resulting in an error like this:
```
# LACT daemon error when using string keys in curve instead of integer
gpus.<gpuID>.fan_control_settings.curve: invalid type: string "39", expected i32 at line 14 column 9
```
This behaviour of LACT is intentional and unlikely to change, see LACT issue [289](https://github.com/ilya-zlobintsev/LACT/issues/289#issuecomment-2002433908). To address this we can manipulate the yaml file with a tool like [yj](https://github.com/sclevine/yj) which can convert numeric keys into integers in yaml files.
Checkout Atemu's [nixos-config](https://github.com/Atemu/nixos-config/blob/ba9ab045452f45d0a32bb7105ad94023493c4506/modules/lact/module.nix#L19-L20) on that. That's not very graceful because it will manipulate every numeric key. But maybe someone finds a more targeted solution.

I was writing a LACT module myself, implementing the LACT config with type validation. This might introduce some maintenance overhead whenever LACT introduces changes to their config. But if that trade-off would be acceptable I would be happy to contribute to this PR.

Anyway, if you need help here let me know.
