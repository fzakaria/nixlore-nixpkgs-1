From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beszel-agent: init at 0.7.4; beszel: 0.6.2 -> 0.7.4
Date: Sun, 10 Nov 2024 13:35:28 +0000
Message-ID: <354978.rc1835697638@nixpkgs.nixlore.dev>
In-Reply-To: <354978.rc1835680366@nixpkgs.nixlore.dev>
References: <354978@nixpkgs.nixlore.dev> <354978.rc1835680366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354978#discussion_r1835697638
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beszel/package.nix b/pkgs/by-name/be/beszel/package.nix
> @@ -1,84 +1,89 @@
> [...]
> +    depsBuildBuild = [
> +      bun
> +      nodejs-slim
>      ];
>  
> -    buildPhase = ''
> -      runHook preBuild
> +    configurePhase = ''

I did consider using `buildNpmPackage`, but upstream builds it via shell commands in their [Makefile](https://github.com/henrygd/beszel/blob/v0.7.4/beszel/Makefile)... isn't it better™ if we build like they do?

That said, it's like I'm opposed to switch to `buildNpmPackage` if that provides any benefits (and if you can vouch it's the same as the commands in the Makefile - I myself don't know much about Javascript so I wouldn't know).

Can you elaborate?
