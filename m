From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbd: init at 1.50-unstable-2016-01-04
Date: Thu, 25 Apr 2024 10:47:58 +0000
Message-ID: <288104.rc1579268173@nixpkgs.nixlore.dev>
In-Reply-To: <288104.rc1579205872@nixpkgs.nixlore.dev>
References: <288104@nixpkgs.nixlore.dev> <288104.rc1579205872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288104#discussion_r1579268173
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbd/package.nix b/pkgs/by-name/db/dbd/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  makeFlags = [
> +    "PREFIX=${placeholder "out"}"
> +    "CC=${stdenv.cc.targetPrefix}cc"
> +  ];
> +
> +  buildFlags = lib.optionals stdenv.isDarwin [ "darwin" ] ++ lib.optionals (stdenv.hostPlatform.isUnix && !stdenv.isDarwin) [ "unix" ];

> Can this be added to `makeFlags`?

@emilytrau fixed.
