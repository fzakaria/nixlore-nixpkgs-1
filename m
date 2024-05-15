From: "malt3" <malt3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvisor: fix ldconfig path
Date: Wed, 15 May 2024 14:13:07 +0000
Message-ID: <311951.rc1601731455@nixpkgs.nixlore.dev>
In-Reply-To: <311951.patch.da7ae1baf810@nixpkgs.nixlore.dev>
References: <311951@nixpkgs.nixlore.dev> <311951.patch.da7ae1baf810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311951#discussion_r1601731455
X-GitHub-Login: malt3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gv/gvisor/package.nix b/pkgs/by-name/gv/gvisor/package.nix
> @@ -23,6 +24,19 @@ buildGoModule {
> [...]
>  
> +  patches = [
> +    # gVisor tries to use /sbin/ldconfig, which is not available in NixOS. This
> +    # patch inserts a placeholder for the path to ldconfig, which later is replaced
> +    # with the actual path to ldconfig from the glibc package.
> +    ./0001-container-fix-ldconfig-path.patch
> +  ];
> +

```suggestion
```

I think this can be simplified, since the gvisor here already needs to run with some nix dependencies (so no fallback to `/sbin/ldconig` or `/sbin/ldconig.real` is required.

Also see the other comment.
