From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxKernel.packages.new-lg4ff: 0-unstable-2024-11-25 -> 0.5.0
Date: Sat, 14 Jun 2025 13:00:25 +0000
Message-ID: <411809.c2972751655@nixpkgs.nixlore.dev>
In-Reply-To: <411809@nixpkgs.nixlore.dev>
References: <411809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411809#issuecomment-2972751655
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should avoid `kernelPatches` in here. It will force a kernel compilation. I assume It won't be in the binary cache when you enable lg4ff. Even if it gets cached, it will be a waste of resources for such a small module.
> 
> Is it possible to pass the config arguments to new-lg4ff in `extraModulePackages` and handle them in `pkgs/os-specific/linux/new-lg4ff/default.nix` ?

I'm not sure how else to solve this. The kernel needs to be built with `CONFIG_LOGIWHEELS_FF`. I'm not sure what changed, since this used to be the case prior to 6.15.
