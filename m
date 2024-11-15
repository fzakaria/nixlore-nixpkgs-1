From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdctl: 1.7.7 -> 2.0.0
Date: Fri, 15 Nov 2024 14:02:31 +0000
Message-ID: <354002.rc1843846895@nixpkgs.nixlore.dev>
In-Reply-To: <354002.patch.1413992f40fd@nixpkgs.nixlore.dev>
References: <354002@nixpkgs.nixlore.dev> <354002.patch.1413992f40fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354002#discussion_r1843846895
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nerdctl/package.nix b/pkgs/by-name/ne/nerdctl/package.nix
> @@ -54,7 +68,22 @@ buildGoModule rec {
> [...]
> +      "armv7l-linux"
> +
> +      "powerpc64le-linux"
> +      "riscv64-linux"
> +      "s390x-linux"
> +
> +      "x86_64-freebsd"
> +    ];

```suggestion
    platforms = lib.platforms.linux ++ [ "x86_64-freebsd" ];
```

Is this the intent of the change? Seems cleaner and would be a separate commit for changing platform support.
