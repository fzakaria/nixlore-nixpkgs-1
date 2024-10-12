From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cpplint: 1.7.0 -> 2.0.0
Date: Sat, 12 Oct 2024 08:14:32 +0000
Message-ID: <347694.rc1797631320@nixpkgs.nixlore.dev>
In-Reply-To: <347694.rc1797516116@nixpkgs.nixlore.dev>
References: <347694@nixpkgs.nixlore.dev> <347694.rc1797516116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347694#discussion_r1797631320
X-GitHub-Login: GaetanLepage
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

I tried the following:

1) Adding `pytest-cov-stub` (and not `pytest-cov`):
```
Executing pytestCheckPhase
ERROR: Missing required plugins: pytest-cov
```

2) Having both `pytest-cov` and `pytest-cov-stub`:
The tests do run but still fail at the end with
```
FAIL Required test coverage of 90% not reached. Total coverage: 89.56%
```

Is there something I missed ?
