From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: use makeShellWrapper instead to wrap program to support command line options
Date: Sun, 31 Mar 2024 09:48:21 +0000
Message-ID: <300443.rc1545591147@nixpkgs.nixlore.dev>
In-Reply-To: <300443.rc1545587700@nixpkgs.nixlore.dev>
References: <300443@nixpkgs.nixlore.dev> <300443.rc1545587700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300443#discussion_r1545591147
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

> but we need to use `gappsWrapperArgs` instead of `makeWrapper`, right?

~~Exactly. That is why I also created a separate commit along w/ this pr: https://github.com/NixOS/nixpkgs/commit/e6382fee6e41023e6cd02f75ffd0b09ac0f4255a .~~
Not really. Worth to notice that `makeWrapper` args also applied for `wrapGAppsHook`. We do not need to specify `gappsWrapperArgs` individually. Feel free to test for yourself.
