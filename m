From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.sismic: init at 1.6.6
Date: Sun, 18 Aug 2024 12:40:08 +0000
Message-ID: <335556.rc1720968035@nixpkgs.nixlore.dev>
In-Reply-To: <335556.patch.15ef46e148d0@nixpkgs.nixlore.dev>
References: <335556@nixpkgs.nixlore.dev> <335556.patch.15ef46e148d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335556#discussion_r1720968035
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sismic/default.nix b/pkgs/development/python-modules/sismic/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  # Remove broken tests "fixture 'mocker' not found"
> +  postPatch = ''
> +    rm tests/test_bdd.py
> +    rm tests/test_code.py
> +    rm tests/test_clock.py
> +    rm tests/test_runner.py
> +    rm tests/test_property.py
> +  '';

You need to add `pytest-mock` to `nativeCheckInputs`.
Otherwise, use `disabledTestPaths` instead.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#common-issues-common-issues
