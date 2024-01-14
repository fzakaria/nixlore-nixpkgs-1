From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.python-crontab: disable failing test
Date: Sun, 14 Jan 2024 06:10:05 +0000
Message-ID: <280766.rc1451663859@nixpkgs.nixlore.dev>
In-Reply-To: <280766.patch.05a21a1870bd@nixpkgs.nixlore.dev>
References: <280766@nixpkgs.nixlore.dev> <280766.patch.05a21a1870bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280766#discussion_r1451663859
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-crontab/default.nix b/pkgs/development/python-modules/python-crontab/default.nix
> @@ -37,6 +37,8 @@ buildPythonPackage rec {
>      "test_03_usage"
>      # AssertionError: 4 != 0
>      "test_19_frequency_at_month"
> +    # AssertionError: 48 != 24

The reason this fails is because test is assuming $CURRENT_YEAR is not a leap year

Maybe add that to the description?
