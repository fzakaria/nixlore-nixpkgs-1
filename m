From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openttd: fix build against icu-76
Date: Mon, 24 Feb 2025 03:19:49 +0000
Message-ID: <384511.rc1967003807@nixpkgs.nixlore.dev>
In-Reply-To: <384511.rc1966862176@nixpkgs.nixlore.dev>
References: <384511@nixpkgs.nixlore.dev> <384511.rc1966862176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384511#discussion_r1967003807
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openttd/jgrpp.nix b/pkgs/games/openttd/jgrpp.nix
> @@ -10,6 +10,7 @@ openttd.overrideAttrs (oldAttrs: rec {
>      rev = "jgrpp-${version}";
>      hash = "sha256-aEmuwWNxqjuLmiWMrqwTUtCwdwDMA00eQspCHntxEXw=";
>    };
> +  patches = [];

Agreed. 

I think a better pattern is having a generic openttd builder function with `src`, `patches` and `version` arguments. 

A good example of this is https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ms/msgpack/package.nix
