From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docopts: Expose docopts.sh as well as docopts itself
Date: Sat, 27 Sep 2025 09:22:09 +0000
Message-ID: <408168.rc2384014034@nixpkgs.nixlore.dev>
In-Reply-To: <408168.patch.7b1044ae414f@nixpkgs.nixlore.dev>
References: <408168@nixpkgs.nixlore.dev> <408168.patch.7b1044ae414f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408168#discussion_r2384014034
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docopts/package.nix b/pkgs/by-name/do/docopts/package.nix
> @@ -23,6 +23,11 @@ buildGoModule rec {
>      })
>    ];
>  
> +  postInstall = ''
> +    cp ${src}/docopts.sh $out/bin/docopts.sh
> +    chmod +x $out/bin/docopts.sh

```suggestion
    install -Dm 644 docopts.sh -t $out/bin
```

- No need to use `${src}` if you're in the build. You're already in the unpacked sources directory. In fact `${src}` would not have been patched, although I guess it's not a problem here.
- This file doesn't need to be executable

I guess that `docopts.sh` is a standard feature of this package, so maybe a comment here isn't that helpful...

Also, it would be worth consider patching `docopts.sh` to use binaries from the right paths from the get go (like `grep`, `awk`, `getopts`) but I'm not familiar with docopts so I don't know if that's a good idea
