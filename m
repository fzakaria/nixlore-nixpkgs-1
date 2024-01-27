From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/paperless: use nltk_data package as NLTK data source
Date: Sat, 27 Jan 2024 21:52:15 +0000
Message-ID: <279677.rc1468662425@nixpkgs.nixlore.dev>
In-Reply-To: <279677.rc1468660405@nixpkgs.nixlore.dev>
References: <279677@nixpkgs.nixlore.dev> <279677.rc1468660405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279677#discussion_r1468662425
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

And now re-reading it, this looks like the test is (somewhat) inverted?

The [documentation](https://docs.paperless-ngx.com/configuration/#PAPERLESS_ENABLE_NLTK) lists the default as `true`, and the way you wrote the test, `PAPERLESS_NLTK_DIR` is defined if:
1. The user does _not_ define a value for `PAPERLESS_ENABLE_NLTK`: this is sensible enough, since it is enabled by default.
2. The user sets `PAPERLESS_ENABLE_NLTK = false`: which seems counterproductive...

So the actual suggestion should be:

```suggestion
  } // optionalAttrs (cfg.settings.PAPERLESS_ENABLE_NLTK or true) {
```

Which should do the right thing.
