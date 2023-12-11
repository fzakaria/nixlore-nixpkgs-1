From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-terminal-exec: init at unstable-2023-12-08
Date: Mon, 11 Dec 2023 11:19:43 +0000
Message-ID: <273386.rc1422324028@nixpkgs.nixlore.dev>
In-Reply-To: <273386.patch.6ff039d24c4c@nixpkgs.nixlore.dev>
References: <273386@nixpkgs.nixlore.dev> <273386.patch.6ff039d24c4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273386#discussion_r1422324028
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-terminal-exec/package.nix b/pkgs/by-name/xd/xdg-terminal-exec/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  dontBuild = true;
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp xdg-terminal-exec $out/bin

```suggestion
    install -Dm555 xdg-terminal-exec -t $out/bin
```
and the `mkdir` line can be removed
