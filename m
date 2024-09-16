From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: recommend usage of `--use-remote-sudo` when switching configurations
Date: Mon, 16 Sep 2024 20:47:43 +0000
Message-ID: <342338.rc1761944936@nixpkgs.nixlore.dev>
In-Reply-To: <342338.rc1761492532@nixpkgs.nixlore.dev>
References: <342338@nixpkgs.nixlore.dev> <342338.rc1761492532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342338#discussion_r1761944936
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/changing-config.chapter.md b/nixos/doc/manual/installation/changing-config.chapter.md
> @@ -5,12 +5,13 @@ configuration of your machine. Whenever you've [changed
>  something](#ch-configuration) in that file, you should do
>  
>  ```ShellSession
> -# nixos-rebuild switch
> +$ nixos-rebuild switch --use-remote-sudo

Yeah, I don't think we should expand this PR to changing the flag name.

When we do so in another PR, I'm not exactly sure if `--sudo` is the best replacement. The script itself should probably use Polkit to match systemd's authentication system, and the flag could be a generic `--authenticate-when-needed` (but worded more concisely)
