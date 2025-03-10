From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .editorconfig: unify free-standing bash indent with Nix-embedded bash indent
Date: Mon, 10 Mar 2025 10:03:11 +0000
Message-ID: <388089.rc1986971026@nixpkgs.nixlore.dev>
In-Reply-To: <388089.rc1986072360@nixpkgs.nixlore.dev>
References: <388089@nixpkgs.nixlore.dev> <388089.rc1986072360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388089#discussion_r1986971026
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.editorconfig b/.editorconfig
> @@ -35,8 +35,12 @@ indent_size = 1
>  [*.{json,lock,md,nix,rb}]
>  indent_size = 2
>  
> -# Match perl/python/shell scripts, set indent width of four
> -[*.{bash,pl,pm,py,sh}]
> +# Match all the Bash code in Nix files, set indent width of two
> +[*.{bash,sh}]

> that having shell code written from Nix and shell code written in a free-standing file look the same is Good, Actually.

👍🏼 

> People can always have an "format" commit before doing any other changes.

Yeah, true but it is kinda annoying if you are forced to do them as otherwise your editor is acting up with every new line and you basically can't code unless you have done the format.

> Any change is going to be annoying. Frankly, the current situation is annoying.

Any change to shell files and nix files are super annoying because we have many of those files and lots of files which rebuild everything.
