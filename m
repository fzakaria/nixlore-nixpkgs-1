From: "fee1-dead" <fee1-dead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: use makeShellWrapper instead to wrap program to support command line options
Date: Sun, 31 Mar 2024 09:45:48 +0000
Message-ID: <300443.rc1545590803@nixpkgs.nixlore.dev>
In-Reply-To: <300443.rc1545587700@nixpkgs.nixlore.dev>
References: <300443@nixpkgs.nixlore.dev> <300443.rc1545587700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300443#discussion_r1545590803
X-GitHub-Login: fee1-dead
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

but we need to use `gappsWrapperArgs` instead of `makeWrapper`, right?
