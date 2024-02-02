From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Fri, 02 Feb 2024 00:46:16 +0000
Message-ID: <285660.rc1475382818@nixpkgs.nixlore.dev>
In-Reply-To: <285660.rc1475366778@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev> <285660.rc1475366778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#discussion_r1475382818
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xppen/default.nix b/pkgs/tools/misc/xppen/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  dontBuild = true;
> +  dontCheck = true;
> +
> +  unpackPhase = ''
> +        runHook preUnpack
> +        tar xzvf ${src} --strip-components=1
> +        runHook postUnpack
> +  '';

Yes it is because of the extension. I tried many things but couldn't do anything about it, the resulting file in the nix store gets a crazy long name that ends in `file.html?id=1936&pid=990&ext=gz`. I sure will try to use fetchzip, I didn't know you can tell it what extension to look for, I guess the name is a bit misleading :⁠-⁠)
