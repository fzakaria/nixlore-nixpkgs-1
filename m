From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dleyna-core: fix build on darwin
Date: Thu, 30 May 2024 14:59:47 +0000
Message-ID: <315870.rc1620883498@nixpkgs.nixlore.dev>
In-Reply-To: <315870.patch.42033c784714@nixpkgs.nixlore.dev>
References: <315870@nixpkgs.nixlore.dev> <315870.patch.42033c784714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315870#discussion_r1620883498
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dleyna-core/default.nix b/pkgs/development/libraries/dleyna-core/default.nix
> @@ -32,6 +32,11 @@ stdenv.mkDerivation rec {
>      gupnp
>    ];
>  
> +  env.NIX_CFLAGS_COMPILE = toString (lib.optionals stdenv.isDarwin [

Should not this be `isClang`?

We really need to upgrade to newer version, this is EOL.
