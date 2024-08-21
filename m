From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pluginupdate.py: add support for adding/updating individual plugins
Date: Wed, 21 Aug 2024 01:24:18 +0000
Message-ID: <336137.rc1724161544@nixpkgs.nixlore.dev>
In-Reply-To: <336137.rc1723864429@nixpkgs.nixlore.dev>
References: <336137@nixpkgs.nixlore.dev> <336137.rc1723864429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336137#discussion_r1724161544
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/pluginupdate.py b/maintainers/scripts/pluginupdate.py
> @@ -753,15 +845,26 @@ def rewrite_input(
> [...]
>                      "new": new_plugin.normalized_name,
>                      "date": cur_date_iso,
>                  }
> +
> +            # remove plugin from index file, so we won't add it
> +            # to deprecations again
> +            for i, plugin in enumerate(plugins):
> +                if plugin.name == pdesc.name:

Time for some cleaning 🧹
