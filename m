From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programs.nextflow: init
Date: Tue, 27 May 2025 09:35:57 +0000
Message-ID: <402358.c2911856877@nixpkgs.nixlore.dev>
In-Reply-To: <402358@nixpkgs.nixlore.dev>
References: <402358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402358#issuecomment-2911856877
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, to summarise option 0:
> 
>     1. I can install `nextflow` with `programs.nextflow` in `configuration.nix`
> 
>     2. At the same time, I can create 3 different development environments, each with its own version of `nextflow`, but only if I use `services.envfs.enable = true;`?

Once you have done 1. you do not need to manually add `services.envfs.enable = true;` anymore because programs.nextflow [does this already](https://github.com/rollf/nixpkgs/blob/programs.nextflow/nixos/modules/programs/nextflow.nix#L22).

EDIT: This means when we go with option 0 and you want specific nextflow versions in your flakes, you'll just install it globally (using `programs.nextflow`) and everything is just fine in your flakes, too. OR: You only do 2. as you mentioned and add envfs manually.
