From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-defaults: init at 0.2.9
Date: Tue, 22 Apr 2025 20:25:17 +0000
Message-ID: <399279.rc2054803680@nixpkgs.nixlore.dev>
In-Reply-To: <399279.rc2054650269@nixpkgs.nixlore.dev>
References: <399279@nixpkgs.nixlore.dev> <399279.rc2054650269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399279#discussion_r2054803680
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-defaults/default.nix b/pkgs/development/python-modules/colcon-defaults/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    pytest-repeat
> +    pytest-rerunfailures
> +  ];
> +
> +  disabledTestPaths = [
> +    # Skip the linter and spell check tests that require additional dependencies
> +    "test/test_flake8.py"
> +    "test/test_spell_check.py"

Actually, this is something we usually do on the python package set.
Those tests do not serve any purpose and they add downstream consumers to the `flake8`, `ruff` and other linters/formatters.
This adds things to rebuild when updating these tools.
It is actually preferable to disable such tests.
