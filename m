From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.babeltrace: init at 1.5.11
Date: Sun, 16 Jun 2024 04:41:21 +0000
Message-ID: <310617.rc1641608811@nixpkgs.nixlore.dev>
In-Reply-To: <310617.patch.e4e8867d5b57@nixpkgs.nixlore.dev>
References: <310617@nixpkgs.nixlore.dev> <310617.patch.e4e8867d5b57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310617#discussion_r1641608811
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/babeltrace2/package.nix b/pkgs/by-name/ba/babeltrace2/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +      hash = "sha256-1hlEkPcRUpf2+iEXqHXcCDOaLTg+eaVcahqZlA8m5QY=";
> +    })
> +    (fetchpatch {
> +      # fix: python: monkey patch the proper sysconfig implementation
> +      url = "https://github.com/efficios/babeltrace/commit/927263e4ea62877af7240cfdb1514ae949dbfc2e.patch";
> +      hash = "sha256-HNRQ7uw26FUKCQ/my6//OL2xsHdOGlQUq5zIKtg9OGw=";
> +    })
> +  ];

I'm pretty sure that if you'd apply these patches for the build with `enablePython = false`,  it wouldn't have hurt it. I find it slightly better to do apply them unconditionally because this way if all of a sudden they won't apply, all consumers of this expression - i.e consumers of all babeltrace2 attributes will notice. Think also of `nixpkgs-update` that will not fail to update `babeltrace2` even though the patches don't apply, because the current conditional doesn't apply them.
