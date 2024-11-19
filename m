From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] calibre-web: 0.6.22 -> 0.6.24
Date: Tue, 19 Nov 2024 03:37:03 +0000
Message-ID: <356882.rc1847592779@nixpkgs.nixlore.dev>
In-Reply-To: <356882.rc1846682098@nixpkgs.nixlore.dev>
References: <356882@nixpkgs.nixlore.dev> <356882.rc1846682098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356882#discussion_r1847592779
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-profiling/default.nix b/pkgs/development/python-modules/pytest-profiling/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pytest-virtualenv
> +    pytestCheckHook
> +  ];
> +
> +  # ValueError: 'int' is not callable
> +  doCheck = false;

Yes, as I had some tests fail while working on this, but eventually ran into this issue when first starting `pytest`. If we can solve the latter the former is likely still be a problem, so it's nice to still have `disabledTests`
