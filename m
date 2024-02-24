From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbd: init at 1.50-unstable-2016-01-04
Date: Sat, 24 Feb 2024 11:20:37 +0000
Message-ID: <288104.rc1501407868@nixpkgs.nixlore.dev>
In-Reply-To: <288104.rc1501404318@nixpkgs.nixlore.dev>
References: <288104@nixpkgs.nixlore.dev> <288104.rc1501404318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288104#discussion_r1501407868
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
> +    "PREFIX=${placeholder "out"}/local"
> +    "CC=cc"
> +  ];
> +
> +  buildFlags = lib.optional stdenv.hostPlatform.isDarwin [ "darwin" ] ++ lib.optional stdenv.hostPlatform.isUnix [ "unix" ] ++ lib.optional stdenv.hostPlatform.isWindows [ "win32" ];

In theory, according to the [Makefile](https://github.com/gitdurandal/dbd/blob/master/Makefile), `unix` should evaluate only `Linux, NetBSD, FreeBSD, OpenBSD`. Maybe the developer just mislabeled.
