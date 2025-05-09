From: "npyramid" <npyramid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11-565.77-6.14
Date: Fri, 09 May 2025 17:05:01 +0000
Message-ID: <396716.c2867312782@nixpkgs.nixlore.dev>
In-Reply-To: <396716@nixpkgs.nixlore.dev>
References: <396716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396716#issuecomment-2867312782
X-GitHub-Login: npyramid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm still new to nix and the maintenance process of `nixpkgs`. Could someone help me understand how this error came to be on `stable`?
> > I assume that the combination of:
> > 
> > * `stable` branch
> > * `boot.kernelPackages = pkgs.linuxPackages_latest`
> > * `config.boot.kernelPackages.nvidiaPackages.stable`
> > 
> > puts me into the same group as the majority of Nixos users with modern-ish Nvidia cards. So does this error currently impact a wide range of users, or is it much more narrow? mb due to my hardware packages combination?
> > If this build error's trigger is not super narrow, wasn't it supposed to be automatically caught before this kernel+driver combination was promoted to `stable`?
> 
> I believe using `boot.kernelPackages = pkgs.linuxPackages_latest` with the `stable` NVIDIA drivers is the issue. Stable nixpkgs uses kernel 6.6 at the moment, which works well with stable drivers, but this is not true for later kernel versions.
> 
> According to [this Discourse post](https://discourse.nixos.org/t/error-when-compiling-nvidia-drivers-struct-drm-driver-has-no-member-named-dumb-destroy/30818) which seems to be about a similar issue arising in the past:
> 
> > In a nutshell however, the basic problem is that not all kernels are compatible with all nvidia drivers, becauae it’s an out-of-tree module.

latest !== stable
