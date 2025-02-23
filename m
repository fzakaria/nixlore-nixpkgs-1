From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openttd: fix build against icu-76
Date: Sun, 23 Feb 2025 19:22:05 +0000
Message-ID: <384511.rc1966862176@nixpkgs.nixlore.dev>
In-Reply-To: <384511.patch.5d7780931ea2@nixpkgs.nixlore.dev>
References: <384511@nixpkgs.nixlore.dev> <384511.patch.5d7780931ea2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384511#discussion_r1966862176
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

Musing a bit about this -- this will stomp all existing patches injected by other overrides on `openttd`. If a user had an overlay and wanted to apply a patch in `openttd` and then expected those patches to make it through to `openttd-jgrpp`. 

Is that someone that someone would ever do though? 

I'm okay with it, because I would probably just override `openttd-jrpp` again..
