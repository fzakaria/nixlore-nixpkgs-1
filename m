From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] eb-garamond: add TTF and WOFF
Date: Mon, 20 Jan 2025 16:23:11 +0000
Message-ID: <375307.rc1922636154@nixpkgs.nixlore.dev>
In-Reply-To: <375307.patch.e031d66483bb@nixpkgs.nixlore.dev>
References: <375307@nixpkgs.nixlore.dev> <375307.patch.e031d66483bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375307#discussion_r1922636154
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eb/eb-garamond/package.nix b/pkgs/by-name/eb/eb-garamond/package.nix
> @@ -1,23 +1,40 @@
> [...]
> +  nativeBuildInputs = [
> +    (python3.withPackages (p: [ p.fontforge ]))
> +    ttfautohint
> +  ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    make TAG_COMMIT=${src.rev} TAG=v${version} COMMIT=${src.rev} DATE=19700101

```suggestion
    make
```

While these variables have been introduced in the [master](https://github.com/georgd/EB-Garamond/blob/master/Makefile) branch, they do not exist in [0.016](https://github.com/georgd/EB-Garamond/blob/v0.016/Makefile)
