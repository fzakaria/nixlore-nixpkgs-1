From: "fridtjof" <fridtjof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tt-rss: update feed-icons handling
Date: Thu, 27 Feb 2025 10:56:43 +0000
Message-ID: <371761.rc1973353450@nixpkgs.nixlore.dev>
In-Reply-To: <371761.rc1964363923@nixpkgs.nixlore.dev>
References: <371761@nixpkgs.nixlore.dev> <371761.rc1964363923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371761#discussion_r1973353450
X-GitHub-Login: fridtjof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tt-rss.nix b/nixos/modules/services/web-apps/tt-rss.nix
> @@ -592,8 +592,10 @@ let
> [...]
>            };
>  
> -          locations."^~ /feed-icons" = {
> -            root = "${cfg.root}";
> +          # some clients might still access this old path directly, forward them to the API instead
> +          # e.g. https://apps.apple.com/de/app/tiny-reader-rss/id689519762 at version 2.2.0
> +          locations."^~ /feed-icons/(\\d+)\\.ico" = {
> +            return = "302 /public.php?op=feed_icon&id=$1";

Sure. I'm always a bit cautious with using 301s but maybe i'm worrying too much in this case :D
