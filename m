From: "jorikvanveen" <jorikvanveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] posting: init at 2.3.0
Date: Tue, 11 Feb 2025 16:07:41 +0000
Message-ID: <353386.rc1951140001@nixpkgs.nixlore.dev>
In-Reply-To: <353386.rc1948251635@nixpkgs.nixlore.dev>
References: <353386@nixpkgs.nixlore.dev> <353386.rc1948251635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353386#discussion_r1951140001
X-GitHub-Login: jorikvanveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/posting/package.nix b/pkgs/by-name/po/posting/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +      pydantic-settings
> +      httpx
> +      textual-autocomplete
> +      textual
> +    ]
> +    ++ httpx.optional-dependencies.brotli
> +    ++ textual.optional-dependencies.syntax;
> +

Thanks for reviewing! Unfortunately it seems that posting does not display its version in `--help` or `--version`. Though it does display it in the top left when actually using the TUI, Is it possible to configure `versionCheckHook` to check some other command? The `pytestCheckHook` runs some tests in `tests/test_snapshots.py`, which try to load themes and settings from the XDG data dirs. It's not immediately obvious from the error message which test is responsible, so for now I have excluded the whole file until I get some time to dig a little deeper.

My guess is that I'd need to specify some environment variables such that themes and settings will be loaded from somewhere inside the nix store during testing. How would I go about something like that?
