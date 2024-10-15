From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msedgedriver: init at 130.0.2849.1
Date: Tue, 15 Oct 2024 20:56:41 +0000
Message-ID: <348821.c2415119139@nixpkgs.nixlore.dev>
In-Reply-To: <348821@nixpkgs.nixlore.dev>
References: <348821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348821#issuecomment-2415119139
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > this exists in multiple channels and for multiple platforms but I need help / some guidance as to how to start the others
> 
> To make it work on different architectures, you can use something similar to how it is done with other binary packages like [dbeaver-bin](https://github.com/nixos/nixpkgs/blob/master/pkgs/by-name/db/dbeaver-bin/package.nix#L22-L42).
> 
> I'm not sure what's the best way for channels in `by-name`, a possibility is including a `channel` parameter in the input set (where `lib`, `stdenvNoCC`... live) and making `callPackage`s for each channel in `top-level/all-packages.nix`:
> 
> ```nix
>   msedge = callPackage ../by-name/ms/msedge/package.nix { channel = "stable"; };
>   msedge-beta = callPackage ../by-name/ms/msedge/package.nix { channel = "beta"; };
> ```
> 
> I'll check if this is accepted for `by-name` later.

This is what i tried and it kept being annoyed at me for trying to call it without a specified argument or something

For now this is not important (at least for me) but I would like to improve it later on, maybe move it into `pkgs/development/tools/selenium/msedgedriver`
