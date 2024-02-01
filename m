From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/paperless: use nltk_data package as NLTK data source
Date: Thu, 01 Feb 2024 14:29:25 +0000
Message-ID: <279677.rc1474572559@nixpkgs.nixlore.dev>
In-Reply-To: <279677.rc1474533966@nixpkgs.nixlore.dev>
References: <279677@nixpkgs.nixlore.dev> <279677.rc1474533966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279677#discussion_r1474572559
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -17,13 +16,17 @@ let
> [...]
>    } // optionalAttrs (config.time.timeZone != null) {
>      PAPERLESS_TIME_ZONE = config.time.timeZone;
>    } // optionalAttrs enableRedis {
>      PAPERLESS_REDIS = "unix://${redisServer.unixSocket}";
> +  } // optionalAttrs (cfg.settings.PAPERLESS_ENABLE_NLTK or true) {
> +    PAPERLESS_NLTK_DIR = pkgs.symlinkJoin {
> +      name = "paperless_ngx_nltk_data";
> +      paths = with pkgs.nltk-data; [ punkt snowball_data stopwords ];

You mean by that just the `with pkgs.nltk-data; [ punkt snowball_data stopwords ]` part, right?
