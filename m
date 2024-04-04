From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Mplab X IDE: init at 6.15
Date: Thu, 04 Apr 2024 09:59:27 +0000
Message-ID: <301317.c2036735493@nixpkgs.nixlore.dev>
In-Reply-To: <301317@nixpkgs.nixlore.dev>
References: <301317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301317#issuecomment-2036735493
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> once this is merged remind me to close https://github.com/NixOS/nixpkgs/issues/291504

You can just put `Fixes https://github.com/NixOS/nixpkgs/issues/291504` in the description of this PR, that should do the trick.

> I would like to move this all into a module eventually so that the syntax looks something like
>
> ```
> programs.mplabx = {
>   enable = true;
>   compilers = {
>     xc8.enable = false;
>     xc8.package = pkgs.microchip-xc8;
>     xc16.enable = true;
>     // ...
>   };
> }
> ```
>
> but I am unsure of how to do this atm.

Modules should be on top of the package itself, not a replacement.

Right now, I would suggest to solve this with parameter attributes in `pkgs/applications/editors/mplab-x/default.nix`. Users that want to customize the installation can do this with an overlay, and you can add a NixOS module with the easy-to-use options later on top of this.

An additional advantage is that it makes this package usable on non-NixOS-systems without additional work.

How you implement this exactly depends on how many compilers there are, how big (in MB) each of them is compared to the base package and if there is a subset that is only rarely used.

For example, [sox has `enableX` attributes](https://github.com/NixOS/nixpkgs/blob/23ff7d9dc4f3d553939e7bfe0d2667198f993536/pkgs/applications/misc/audio/sox/default.nix#L9-L28) that are mostly true by default. So the default package has the highest compatibility, but is also the largest. [rsync is configured similarly](https://github.com/NixOS/nixpkgs/blob/d5da6daf9abae2ac283bfd5d791f380744180634/pkgs/applications/networking/sync/rsync/default.nix#L8-L18).

[vim-full takes this a step further](https://github.com/NixOS/nixpkgs/blob/23ff7d9dc4f3d553939e7bfe0d2667198f993536/pkgs/applications/editors/vim/full.nix#L13-L29), by having a `features` parameter, multiple `xSupport` parameters, and a `config` parameter [which is supplied via `vimUtils.makeCustomizable` in all-packages.nix](https://github.com/NixOS/nixpkgs/blob/b136700c7d973be629fddcb14e9dfe61aafd9c49/pkgs/top-level/all-packages.nix#L35458), and allows [calling `vim-full.customize`](https://nixos.org/manual/nixpkgs/stable/#custom-configuration) to change the options without having to specify an overlay.

Another example would be [neovim](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/neovim.nix) and [its accompanying config](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/neovim.nix), though I'm actually uncertain how (or if) the options there actually get to the package.
