From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] singularity-tools: miscellaneous fixes
Date: Sat, 10 Aug 2024 00:37:07 +0000
Message-ID: <332437.rc1712428150@nixpkgs.nixlore.dev>
In-Reply-To: <332437.patch.a1318915d360@nixpkgs.nixlore.dev>
References: <332437@nixpkgs.nixlore.dev> <332437.patch.a1318915d360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332437#discussion_r1712428150
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/singularity-tools/default.nix b/pkgs/build-support/singularity-tools/default.nix
> @@ -105,14 +122,14 @@ rec {
>  
>              # Create runScript and link shell
>              if [ ! -e bin/sh ]; then
> -              ln -s ${runtimeShell} bin/sh
> +              ln -s ${lib.getExe bashInteractive} bin/sh

Why is `runtimeShell` wrong and `bashInteractive` right? I mean, seems to make sense, but I fail to spell it out
