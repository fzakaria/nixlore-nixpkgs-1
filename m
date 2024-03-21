From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pretix, nixos/pretix: Not generating all languages
Date: Thu, 21 Mar 2024 14:04:20 +0000
Message-ID: <297708.c2012389547@nixpkgs.nixlore.dev>
In-Reply-To: <297708@nixpkgs.nixlore.dev>
References: <297708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297708#issuecomment-2012389547
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do have the feeling, that this happens because there is not pretix configuration at build time.

From checking just a couple of languages, the ones showing up in `compilejsi18n` appear to match the ones in [djangos `global_settings.py`](https://github.com/django/django/blob/6a37e9bfae42eb180a8c978a3ade5b41c97c26b1/django/conf/global_settings.py#L51-L151)

And whilst pretix has it's own [list of _available_ languages](https://github.com/pretix/pretix/blob/3b3c668153c513ef6be670a5e09d76d8731d4d18/src/pretix/_base_settings.py#L77-L113), they do not set defaults for `LANGUAGES`. To my understanding (based on heavy use of `grep` ;)), pretix only sets `LANGUAGE` based on the user-provided settings (see [`settings.py`](https://github.com/pretix/pretix/blob/v2024.2.0/src/pretix/settings.py#L487-L495)).
