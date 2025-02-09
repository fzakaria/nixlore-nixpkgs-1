From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Sun, 09 Feb 2025 18:45:04 +0000
Message-ID: <380691.rc1948167932@nixpkgs.nixlore.dev>
In-Reply-To: <380691@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r1948167932
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/update.py b/pkgs/applications/editors/vim/plugins/update.py
> @@ -1,181 +1,176 @@
> [...]
> -                final: prev:
> -                {
> -                """
> -                )
> +@define
> +class MyImpl(ABCBase[MyEntry, MyEntryInfo]):
> +    _default_input_file: Path = field(init=False, default=ROOT / "input.csv")
> +    _default_output_file: Path = field(init=False, default=ROOT / "output.json")

Can we use better names than input/output
