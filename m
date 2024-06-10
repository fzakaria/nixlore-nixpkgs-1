From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make NixOS/nixpkgs Flake pure
Date: Mon, 10 Jun 2024 01:10:14 +0000
Message-ID: <317772.rc1632477086@nixpkgs.nixlore.dev>
In-Reply-To: <317772.rc1632475729@nixpkgs.nixlore.dev>
References: <317772@nixpkgs.nixlore.dev> <317772.rc1632475729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317772#discussion_r1632477086
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -64,13 +67,13 @@
> [...]
>  
>        htmlDocs = {
> -        nixpkgsManual = jobs.manual;
> +        nixpkgsManual = builtins.mapAttrs (_: jobSet: jobSet.manual) jobs;
>          nixosManual = (import ./nixos/release-small.nix {
>            nixpkgs = self;
> -        }).nixos.manual.x86_64-linux;
> +        }).nixos.manual;

Yeah, I'm not sure why we weren't already having these attributes be attribute sets of derivations before. My guess is most people use `x86_64-linux` so why bother for others systems. I mainly wanted to fix the issue I had with this causing failed jobs on Garnix with forks. But now this opens the door to using these things outside of `x86_64-linux` and not rely on binfmt. Really is the best way to go even if compatibility has to be broken. More people are going to transition to non-x86 systems (including myself) in the future so having proper support is key.
