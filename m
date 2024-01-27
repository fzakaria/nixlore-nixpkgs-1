From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/paperless: use nltk_data package as NLTK data source
Date: Sat, 27 Jan 2024 22:46:37 +0000
Message-ID: <279677.rc1468673851@nixpkgs.nixlore.dev>
In-Reply-To: <279677.rc1468660405@nixpkgs.nixlore.dev>
References: <279677@nixpkgs.nixlore.dev> <279677.rc1468660405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279677#discussion_r1468673851
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -17,13 +16,17 @@ let
> [...]
> -    PAPERLESS_NLTK_DIR = nltkDir;
>      PAPERLESS_THUMBNAIL_FONT_NAME = defaultFont;
>      GUNICORN_CMD_ARGS = "--bind=${cfg.address}:${toString cfg.port}";
>    } // optionalAttrs (config.time.timeZone != null) {
>      PAPERLESS_TIME_ZONE = config.time.timeZone;
>    } // optionalAttrs enableRedis {
>      PAPERLESS_REDIS = "unix://${redisServer.unixSocket}";
> +  } // optionalAttrs (!(cfg.settings ? PAPERLESS_ENABLE_NLTK && cfg.settings.PAPERLESS_ENABLE_NLTK)) {

Not quite the same, if we make a table to compare.

First one:

| `PAPERLESS_ENABLE_NLTK` user configuration | `PAPERLESS_NLTK_DIR` defined |
|-|-|
| `<none>` (implicitly enabled by `paperless` itself) | :heavy_check_mark: |
| `true` | :x: |
| `false` | :heavy_check_mark: |

Second one:

| `PAPERLESS_ENABLE_NLTK` user configuration | `PAPERLESS_NLTK_DIR` defined |
|-|-|
| `<none>` (implicitly enabled by `paperless` itself) | :heavy_check_mark: |
| `true` | :heavy_check_mark: |
| `false` | :x: |

Which is what I was explaining above.
