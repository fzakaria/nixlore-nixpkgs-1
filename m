From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copilot-language-server: refactor to use GitHub release
Date: Sat, 08 Mar 2025 21:08:33 +0000
Message-ID: <388201.rc1986155489@nixpkgs.nixlore.dev>
In-Reply-To: <388201.patch.914349126505@nixpkgs.nixlore.dev>
References: <388201@nixpkgs.nixlore.dev> <388201.patch.914349126505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388201#discussion_r1986155489
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/copilot-language-server/package.nix b/pkgs/by-name/co/copilot-language-server/package.nix
> @@ -1,31 +1,55 @@
> [...]
> -  '';
> +  sourceRoot = ".";
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$out"/bin
> +    cp -a "${os}-${arch}"/copilot-language-server "$out"/bin/

opinionated: use `install` and you don't need to `mkdir`. Basically, replace two commands with one single.
