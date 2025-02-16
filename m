From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.textual: 1.0.0 -> 2.1.2
Date: Sun, 16 Feb 2025 13:08:39 +0000
Message-ID: <382551.rc1957322681@nixpkgs.nixlore.dev>
In-Reply-To: <382551.patch.1338c002dd61@nixpkgs.nixlore.dev>
References: <382551@nixpkgs.nixlore.dev> <382551.patch.1338c002dd61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382551#discussion_r1957322681
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual/default.nix b/pkgs/development/python-modules/textual/default.nix
> @@ -87,6 +87,9 @@ buildPythonPackage rec {
>        # https://github.com/Textualize/textual/issues/5449
>        "test_setting_unknown_language"
>        "test_update_highlight_query"
> +
> +      # Flaky, depends on CPU load
> +      "test_auto_refresh"

       >         elapsed = app.run(auto_pilot=quit_after, headless=True)
       >         assert elapsed is not None
       >         # CI can run slower, so we need to give this a bit of margin
       > >       assert 0.2 <= elapsed < 0.8
       > E       assert 0.8156728744506836 < 0.8
       >
       > tests/test_auto_refresh.py:33: AssertionError
