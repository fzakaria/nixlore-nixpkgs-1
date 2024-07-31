From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pygatt: drop nose
Date: Wed, 31 Jul 2024 18:17:45 +0000
Message-ID: <330688.rc1698925753@nixpkgs.nixlore.dev>
In-Reply-To: <330688.r2210845053@nixpkgs.nixlore.dev>
References: <330688@nixpkgs.nixlore.dev> <330688.r2210845053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330688#discussion_r1698925753
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygatt/default.nix b/pkgs/development/python-modules/pygatt/default.nix
> @@ -2,51 +2,56 @@
> [...]
> -    # Not support for Python < 3.4
>      substituteInPlace setup.py \
> -      --replace-fail "'enum-compat'" "" \
> -      --replace-fail "'coverage >= 3.7.1'," "" \
> -      --replace-fail "'nose >= 1.3.7'" ""
> -    substituteInPlace tests/bgapi/test_bgapi.py \
> -       --replace-fail "assertEquals" "assertEqual"
> +      --replace-fail '"coverage == 5.5", ' ""

This should no longer be required, right?
