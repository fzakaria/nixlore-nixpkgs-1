From: "ahoneybun" <ahoneybun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system76-dkms: 1.0.13 -> 1.0.16
Date: Tue, 22 Oct 2024 15:25:19 +0000
Message-ID: <349177.c2429591034@nixpkgs.nixlore.dev>
In-Reply-To: <349177@nixpkgs.nixlore.dev>
References: <349177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349177#issuecomment-2429591034
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think you could set flake.nix's `inputs.nixpkgs.url` to your local nixpkgs path then
> 
> To avoid changing a flake based config you can also use `--override-input`, in this example for the branch directly but of course this could also be a local working tree with a cherry picked commit:
> 
> ```shell
> nix build /etc/nixos#nixosConfigurations.$(hostname -s).config.system.build.toplevel --no-write-lock-file --override-input nixpkgs github:NixOS/nixpkgs/pull/349177/head
> ```
> 
> FWIW this built for me with `hardware.system76.enableAll = true`, whereas if nixpkgs is master or unstable as of yesterday it does not, but I haven't yet tested activating or booting the built profile

I think it may be fairly important to have that enabled since the whole point of this is for a system76 Thelio desktop.
