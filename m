From: "YaroKasear" <YaroKasear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidiaPackages.beta: 550.40.07 -> 555.42.02
Date: Thu, 25 Jul 2024 20:50:32 +0000
Message-ID: <313440.c2251372990@nixpkgs.nixlore.dev>
In-Reply-To: <313440@nixpkgs.nixlore.dev>
References: <313440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313440#issuecomment-2251372990
X-GitHub-Login: YaroKasear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you want this on NixOS 24.05, you can add the following to your configuration:
> 
> ```nix
> hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
>   version = "555.58.02";
>   sha256_64bit = "sha256-xctt4TPRlOJ6r5S54h5W6PT6/3Zy2R4ASNFPu8TSHKM=";
>   sha256_aarch64 = lib.fakeSha256;
>   openSha256 = lib.fakeSha256;
>   settingsSha256 = "sha256-ZpuVZybW6CFN/gz9rx+UJvQ715FZnAOYfHn5jt5Z2C8=";
>   persistencedSha256 = lib.fakeSha256;
> };
> ```

Yeah, I'm doing this now, but I kinda wish I could just keep things to what's maintained in nixpkgs eventually.

> > 
> 
> These are the "offical" criteria for backports: https://github.com/NixOS/nixpkgs/blob/d88425e91ca77d6041fd0c1801012bcbe0fae56b/CONTRIBUTING.md#criteria-for-backporting-changes
> 
> So this won't be backported.
> 
> To use this version regardless you can just install it from the nixos-unstable flake input or channel.

I was about to argue this is a release with new functionality (Wouldn't explicit sync count as "new functionality?"), but I'm guessing there's breaking changes and that's why it's blocked from stable?
