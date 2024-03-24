From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 24 Mar 2024 17:05:22 +0000
Message-ID: <296581.rc1536864353@nixpkgs.nixlore.dev>
In-Reply-To: <296581.rc1536813376@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev> <296581.rc1536813376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#discussion_r1536864353
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -59,6 +59,7 @@
>  , postLinkSignHook ? null, signingUtils ? null
>  }:
>  
> +#assert propagateDoc -> bintools ? man;

I meant to uncomment that! I ran into errors during development that were drastically simplified by this assertion. I've pushed a fix.
