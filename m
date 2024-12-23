From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pandera: init at 0.20.4
Date: Mon, 23 Dec 2024 15:23:23 +0000
Message-ID: <354391.rc1895864918@nixpkgs.nixlore.dev>
In-Reply-To: <354391.rc1895380858@nixpkgs.nixlore.dev>
References: <354391@nixpkgs.nixlore.dev> <354391.rc1895380858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354391#discussion_r1895864918
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandera/default.nix b/pkgs/development/python-modules/pandera/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +      "tests/core/test_docs_setting_column_widths.py" # tests doc generation, requires sphinx
> +      "tests/modin" # requires modin, not in nixpkgs
> +      "tests/mypy/test_static_type_checking.py" # some typing failures
> +      "tests/pyspark" # requires spark
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      # OOM error on ofborg:
> +      "test_engine_geometry_coerce_crs"

Sorry, meant to put this in disabledTests, not disabledTestPaths.
