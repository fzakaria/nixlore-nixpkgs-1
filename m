From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swapspace: init module
Date: Sat, 26 Oct 2024 07:00:34 +0000
Message-ID: <348588.c2439404538@nixpkgs.nixlore.dev>
In-Reply-To: <348588@nixpkgs.nixlore.dev>
References: <348588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348588#issuecomment-2439404538
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Your latest changes removed
> ```
>       after = [
>         "local-fs.target"
>         "swap.target"
>       ];
>       requires = [
>         "local-fs.target"
>         "swap.target"
>       ];
>       wantedBy = [ "multi-user.target" ];
>       documentation = [ "man:swapspace(8)" ];
>       description = "Swapspace, a dynamic swap space manager";
> ```
> While it is true, that those changes are in the upstream unit config and thus will be readable by systemd, the same is not true for Nix itself. Nix can't read the upstream unit config during evaluation. Having information such as `description` available for Nix to read, could allow tools to provide useful information about NixOS modules without having to compile or download any software. If I remember correctly, `wantedBy = ...` is even required for the unit to be installed but I could be wrong on that. Feel free to test.
> As a rule of thumb, I remove everything from `systemd.services.myCoolService.serviceConfig`, which is already present in the upstream unit config, while leaving everything else in `systemd.services.myCoolService` as it is. Unfortunately I don't know how to check which values are actually used by other NixOS modules.

Why would we need things like the description or the orderings at eval time? I think it's actually bad practice to duplicate this if we already have this in the upstream unit file.

Only the install section has to be present in nix code, since systemd doesn't actually handle that part unless you imperatively enable the service, which is why we reimplemented that in nix.

That being said, I'm also not sure that we have the unit file in the right location in the derivation output. I thought they had to be in `lib`, I'm not sure if they are also picked up correctly from `etc`.
