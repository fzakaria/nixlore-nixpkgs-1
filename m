From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cpplint: 1.7.0 -> 2.0.0
Date: Sat, 12 Oct 2024 01:14:53 +0000
Message-ID: <347694.rc1797516116@nixpkgs.nixlore.dev>
In-Reply-To: <347694.patch.e54f70b34a1a@nixpkgs.nixlore.dev>
References: <347694@nixpkgs.nixlore.dev> <347694.patch.e54f70b34a1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347694#discussion_r1797516116
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cpplint/package.nix b/pkgs/by-name/cp/cpplint/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-076363ZwcriPb+Fn9S5jay8oL+LlBTNh+IqQRCAndRo=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace setup.cfg \
> +      --replace-fail "pytest-cov" "" \
> +      --replace-fail "--cov-fail-under=90 --cov=cpplint" ""

We now have the pytest-cov-stub package which we can just add instead
