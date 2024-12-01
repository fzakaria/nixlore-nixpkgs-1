From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnut: init at 0-unstable-2024-07-24
Date: Sun, 01 Dec 2024 20:50:03 +0000
Message-ID: <329566.rc1865011396@nixpkgs.nixlore.dev>
In-Reply-To: <329566.patch.aeaf3c0cecb0@nixpkgs.nixlore.dev>
References: <329566@nixpkgs.nixlore.dev> <329566.patch.aeaf3c0cecb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329566#discussion_r1865011396
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pn/pnut/package.nix b/pkgs/by-name/pn/pnut/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  doCheck = false; # test suite missing cc.sh and not failing on error
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 build/pnut-sh $out/bin/pnut

Seems like upstream intended to install two files here:

https://github.com/udem-dlteam/pnut/blob/44ddd5e976a826aa6e974d8a35f6bd440aea1888/Makefile#L46-L48

Why did you opt for only one of them here? Or did they add that lately?

I assume you added a custom installPhase because of the use of `sudo` upstream. I wonder whether we can do it differently, maybe with a no-op replacement for sudo, so that upstream can add more files as they wish eventually, and we don't have to replicate all those changes here?
