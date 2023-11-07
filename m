From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: add prompt.enable
Date: Tue, 07 Nov 2023 14:10:18 +0000
Message-ID: <265532.rc1384977219@nixpkgs.nixlore.dev>
In-Reply-To: <265532.rc1384864399@nixpkgs.nixlore.dev>
References: <265532@nixpkgs.nixlore.dev> <265532.rc1384864399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265532#discussion_r1384977219
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/git.nix b/nixos/modules/programs/git.nix
> @@ -58,6 +58,10 @@ in
>          '';
>        };
>  
> +      prompt = {
> +        enable = mkEnableOption "automatically sourcing git-prompt.sh";

> Perhaps extend this description a bit?

Will do.
> That said, I'm not sure this module is worth it? You have to configure $PS1 somewhere, and why not source git-prompt.sh there?

On the other hand, it's a fairly costless abstraction--I would much have preferred if I didn't have to manually figure out how to get `__git_ps1` sourced, or even that I had to source `git-prompt.sh` at all. Generally, I don't think it's ever a bad thing to provide a more user-friendly interface, *even if* `$PS1` is a pain to configure anyway.
