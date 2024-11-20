From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xremap: init at 0.8.14
Date: Wed, 20 Nov 2024 03:05:15 +0000
Message-ID: <283278.rc1849436947@nixpkgs.nixlore.dev>
In-Reply-To: <283278.patch.93c0e9cd511e@nixpkgs.nixlore.dev>
References: <283278@nixpkgs.nixlore.dev> <283278.patch.93c0e9cd511e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283278#discussion_r1849436947
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xremap/package.nix b/pkgs/by-name/xr/xremap/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  meta = with lib; {
> +    description = "Key remapper for X11 and Wayland";
> +    homepage = "https://github.com/k0kubun/xremap";
> +    changelog = "https://github.com/k0kubun/xremap/blob/${src.rev}/CHANGELOG.md";
> +    license = licenses.mit;

```suggestion
    license = licenses.mit;
    platforms = platforms.linux;
```

---

As far as I know, xremap only supports Linux

https://github.com/xremap/xremap/blob/b80a23ae81c9476e3c296cdb36d79a755c725a1d/README.md?plain=1#L5

>`xremap` is a key remapper for Linux.

So how about adding `meta.platforms`?

https://github.com/NixOS/nixpkgs/blob/ef58249afdb9a4e99d95540383ccac064b5168f1/doc/stdenv/meta.chapter.md?plain=1#L102-L112
