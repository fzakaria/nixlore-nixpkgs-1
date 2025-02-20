From: "gileri" <gileri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tt-rss: update feed-icons handling
Date: Thu, 20 Feb 2025 21:28:05 +0000
Message-ID: <371761.rc1964363348@nixpkgs.nixlore.dev>
In-Reply-To: <371761.patch.1d27d0ae3819@nixpkgs.nixlore.dev>
References: <371761@nixpkgs.nixlore.dev> <371761.patch.1d27d0ae3819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371761#discussion_r1964363348
X-GitHub-Login: gileri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tt-rss.nix b/nixos/modules/services/web-apps/tt-rss.nix
> @@ -592,8 +592,10 @@ let
>              index = "index.php";
>            };
>  
> -          locations."^~ /feed-icons" = {
> -            root = "${cfg.root}";
> +          # some clients might still access this old path directly, forward them to the API instead
> +          # e.g. https://apps.apple.com/de/app/tiny-reader-rss/id689519762 at version 2.2.0
> +          locations."^~ /feed-icons/(\\d+)\\.ico" = {

Should be `~* /feed-icons/(\\d+)\\.ico`, as `^~` is prefix-matching, not regex.

https://nginx.org/en/docs/http/ngx_http_core_module.html#location
