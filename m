From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix corkscrew
Date: Tue, 12 Dec 2023 19:02:48 +0000
Message-ID: <273806.rc1424458005@nixpkgs.nixlore.dev>
In-Reply-To: <273806.patch.762d26ae8905@nixpkgs.nixlore.dev>
References: <273806@nixpkgs.nixlore.dev> <273806.patch.762d26ae8905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273806#discussion_r1424458005
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/corkscrew/default.nix b/pkgs/tools/networking/corkscrew/default.nix
> @@ -1,23 +1,30 @@
> [...]
>  
> -  preConfigure = ''
> -    ln -sf ${automake}/share/automake-*/config.sub config.sub
> -    ln -sf ${automake}/share/automake-*/config.guess config.guess
> +  buildPhase = ''
> +    autoreconf --install
> +    ./configure --prefix=$out
> +    make

Just use `autoreconfHook`
