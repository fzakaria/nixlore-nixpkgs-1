From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin - Add pam_reattach.so to sudo file
Date: Fri, 08 Mar 2024 21:38:02 +0000
Message-ID: <294208.c1986456046@nixpkgs.nixlore.dev>
In-Reply-To: <294208@nixpkgs.nixlore.dev>
References: <294208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294208#issuecomment-1986456046
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### Describe the bug
> 
> The [pam-reattach](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/os-specific/darwin/pam-reattach/default.nix#L31) module for darwin does not work without more configuration. In particular, the following line must be added to `/etc/pam.d/sudo`:
> 
> 
> 
> ```
> 
> auth       optional       /path/to/pam_reattach.so
> 
> ```
> 
> 
> 
> Currently, I mitigate this with:
> 
> 
> 
> ```
> 
>   # Hack to make pam-reattach work
> 
>   environment.etc."pam.d/sudo_local".text = ''
> 
>     # Written by nix-darwin
> 
>     auth       optional       ${pkgs.pam-reattach}/lib/pam/pam_reattach.so
> 
>     auth       sufficient     pam_tid.so
> 
>   '';
> 
> ```
> 
> 
> 
> However, it is probably better done natively and like `pam` does: 
> 
> 
> 
> https://github.com/LnL7/nix-darwin/blob/550340062c16d7ef8c2cc20a3d2b97bcd3c6b6f6/modules/security/pam.nix#L24-L36
> 
> 
> 
> ### Steps To Reproduce
> 
> Steps to reproduce the behavior:
> 
> 1. Enable pam: `security.pam.enableSudoTouchIdAuth = true;`
> 
> 2. Add pam-reattach
> 
> 
> 
> ### Expected behavior
> 
> pam-reattach should work without any more configuration
> 
> 
> 
> ### Additional context
> 
> This is because pam-reattach is never inserted into the sudo authentication system. See https://github.com/fabianishere/pam_reattach?tab=readme-ov-file#usage
> 
> 
> 
> ### Notify maintainers
> 
> 
> 
> @lockejan 
> 
> 
> 
> ### Metadata
> 
> ```console
> 
> [user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
> 
>  - system: `"aarch64-darwin"`
> 
>  - host os: `Darwin 23.2.0, macOS 14.2.1`
> 
>  - multi-user?: `yes`
> 
>  - sandbox: `no`
> 
>  - version: `nix-env (Nix) 2.18.1`
> 
>  - channels(root): `"nixpkgs"`
> 
>  - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
> 
> ```

Hey, you are right about the current state of pam-reattach, but pkg configuration should be part of nix-darwin not nixpkgs anyway. There have been several attempts made to add such to nix-darwin, but nothing that enough people could agree on. I can't recall the exact issues and PRs in nix-darwin. Sry.

If you'd like to push this topic, I'd suggest you do so in the nix-darwin repo.✌️
