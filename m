From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openttd: fix build against icu-76
Date: Sun, 23 Feb 2025 21:51:52 +0000
Message-ID: <384511.rc1966899085@nixpkgs.nixlore.dev>
In-Reply-To: <384511.rc1966862176@nixpkgs.nixlore.dev>
References: <384511@nixpkgs.nixlore.dev> <384511.rc1966862176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384511#discussion_r1966899085
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openttd/jgrpp.nix b/pkgs/games/openttd/jgrpp.nix
> @@ -10,6 +10,7 @@ openttd.overrideAttrs (oldAttrs: rec {
>      rev = "jgrpp-${version}";
>      hash = "sha256-aEmuwWNxqjuLmiWMrqwTUtCwdwDMA00eQspCHntxEXw=";
>    };
> +  patches = [];

I would say that ideally the packages should not reuse one another's implementation using `overrideAttrs` unless they are almost identical. In this case even source trees used in `openttd` and `jgrpp` are different. This breakage was quite a surprise to me.
