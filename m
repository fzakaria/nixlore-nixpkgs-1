From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Sun, 24 Nov 2024 00:37:02 +0000
Message-ID: <354543.rc1855318593@nixpkgs.nixlore.dev>
In-Reply-To: <354543.patch.ee2bb9be3e79@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev> <354543.patch.ee2bb9be3e79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#discussion_r1855318593
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nerd-fonts/update.py b/pkgs/data/fonts/nerd-fonts/update.py
> @@ -0,0 +1,90 @@
> [...]
> +
> +RELEASE_INFO_FILENAME = "release.json"
> +FONTS_INFO_FILENAME = "fonts.json"
> +CHECKSUMS_FILENAME = "checksums.json"
> +
> +def fetchjson(url):
> +    with ureq.urlopen(url) as r:
> +        return json.loads(r.read())

Nit: This and the other `open` trigger https://docs.astral.sh/ruff/rules/unspecified-encoding/. Suggest to add `, encoding="utf-8"` to both.
