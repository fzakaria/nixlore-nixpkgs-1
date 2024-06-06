From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renovate: init at 37.393.0
Date: Thu, 06 Jun 2024 14:31:15 +0000
Message-ID: <317764.rc1629669035@nixpkgs.nixlore.dev>
In-Reply-To: <317764.patch.5e97bc3b0a78@nixpkgs.nixlore.dev>
References: <317764@nixpkgs.nixlore.dev> <317764.patch.5e97bc3b0a78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317764#discussion_r1629669035
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renovate/package.nix b/pkgs/by-name/re/renovate/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    pnpm build
> +
> +    rm -r node_modules
> +    pnpm install --prod --offline --ignore-scripts

This can be done with prune iirc
```suggestion
    pnpm prune --prod --offline --ignore-scripts
```
