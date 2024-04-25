From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbd: init at 1.50-unstable-2016-01-04
Date: Thu, 25 Apr 2024 09:56:10 +0000
Message-ID: <288104.rc1579206164@nixpkgs.nixlore.dev>
In-Reply-To: <288104.patch.001ed29519b1@nixpkgs.nixlore.dev>
References: <288104@nixpkgs.nixlore.dev> <288104.patch.001ed29519b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288104#discussion_r1579206164
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbd/package.nix b/pkgs/by-name/db/dbd/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    "PREFIX=${placeholder "out"}"
> +    "CC=${stdenv.cc.targetPrefix}cc"
> +  ];
> +
> +  buildFlags = lib.optionals stdenv.isDarwin [ "darwin" ] ++ lib.optionals (stdenv.hostPlatform.isUnix && !stdenv.isDarwin) [ "unix" ];
> +
> +  meta = with lib; {
> +    description = "A Netcat-clone, designed to be portable and offer strong encryption";

Convention is to remove leading `A`'s
```suggestion
    description = "Netcat-clone, designed to be portable and offer strong encryption";
```
