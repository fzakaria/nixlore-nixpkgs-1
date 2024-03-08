From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nibtools: init at unstable-2024-02-22
Date: Fri, 08 Mar 2024 20:43:06 +0000
Message-ID: <291564.rc1518272671@nixpkgs.nixlore.dev>
In-Reply-To: <291564.patch.6368a5e1afc9@nixpkgs.nixlore.dev>
References: <291564@nixpkgs.nixlore.dev> <291564.patch.6368a5e1afc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291564#discussion_r1518272671
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nibtools/package.nix b/pkgs/by-name/ni/nibtools/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  buildInputs = [
> +    opencbm
> +  ];
> +
> +  buildPhase = ''
> +    mkdir build
> +    make -f GNU/Makefile linux
> +  '';

```suggestion
  preBuild = "mkdir build";
  makeFlags = [ "-f" "GNU/Makefile" "linux" ];
```

it's best to not override phases if you don't have to.
