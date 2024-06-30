From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.astropy: apply patch removing the usage of polyfill.io
Date: Sun, 30 Jun 2024 15:58:47 +0000
Message-ID: <323595.rc1660207004@nixpkgs.nixlore.dev>
In-Reply-To: <323595.patch.d255fc2ddb24@nixpkgs.nixlore.dev>
References: <323595@nixpkgs.nixlore.dev> <323595.patch.d255fc2ddb24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323595#discussion_r1660207004
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astropy/default.nix b/pkgs/development/python-modules/astropy/default.nix
> @@ -83,6 +92,8 @@ buildPythonPackage rec {
>      "test_sidereal_lon_independent"
>      "test_timedelta_full_precision_arithmetic"
>      "test_datetime_to_timedelta"
> +
> +    "test_datetime_difference_agrees_with_timedelta_no_hypothesis"

How is this related to the malware? The source code for the test doesn't seem to be related to the HTML template:

https://github.com/astropy/astropy/blob/v6.0.1/astropy/time/tests/test_precision.py#L759

The package seem to build fine as of today:

https://hydra.nixos.org/build/263062097
