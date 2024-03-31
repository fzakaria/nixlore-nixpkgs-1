From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: use makeShellWrapper instead to wrap program to support command line options
Date: Sun, 31 Mar 2024 09:32:10 +0000
Message-ID: <300443.rc1545588691@nixpkgs.nixlore.dev>
In-Reply-To: <300443.rc1545587700@nixpkgs.nixlore.dev>
References: <300443@nixpkgs.nixlore.dev> <300443.rc1545587700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300443#discussion_r1545588691
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/qq/default.nix b/pkgs/applications/networking/instant-messengers/qq/default.nix
> @@ -19,7 +19,8 @@
>  , vips
>  , at-spi2-core
>  , autoPatchelfHook
> -, makeWrapper
> +, wrapGAppsHook
> +, commandLineArgs ? ""

> But why? Didn't you say we should use
> 
> https://github.com/NixOS/nixpkgs/blob/04e15baaadf09ff9043458d84459d51d94ea2501/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix#L160-L164
> instead?

Because we would like to resolve two usages in one pr:
- Someone would like pass custom options (like https://github.com/NixOS/nixpkgs/pull/284788) so that `qq` can runs better on their machines.
- However, someone else (like me) simply wanna `qq` works. Not really care too much about command line options.

If we only use: https://github.com/NixOS/nixpkgs/blob/04e15baaadf09ff9043458d84459d51d94ea2501/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix#L160-L164
Then this pr is not helpful for the first usage.

I do not want to break someone else's usage, so that is why I instead open this pr.
