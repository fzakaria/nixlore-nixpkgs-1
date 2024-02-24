From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbd: init at 1.50-unstable-2016-01-04
Date: Sat, 24 Feb 2024 11:45:05 +0000
Message-ID: <288104.rc1501415031@nixpkgs.nixlore.dev>
In-Reply-To: <288104.patch.001ed29519b1@nixpkgs.nixlore.dev>
References: <288104@nixpkgs.nixlore.dev> <288104.patch.001ed29519b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288104#discussion_r1501415031
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbd/package.nix b/pkgs/by-name/db/dbd/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  makeFlags = [
> +    "PREFIX=${placeholder "out"}/local"
> +    "CC=${stdenv.cc.targetPrefix}cc"
> +  ];
> +
> +  buildFlags = lib.optional stdenv.hostPlatform.isDarwin [ "darwin" ] ++ lib.optional stdenv.hostPlatform.isUnix [ "unix" ];

```suggestion
  buildFlags = lib.optionals stdenv.isDarwin [ "darwin" ] ++ lib.optionals (stdenv.hostPlatform.isUnix && !stdenv.isDarwin) [ "unix" ];
```
