From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.botorch: disable failing test on aarch64-darwin
Date: Thu, 31 Oct 2024 19:30:36 +0000
Message-ID: <352613.rc1825068091@nixpkgs.nixlore.dev>
In-Reply-To: <352613.rc1825051127@nixpkgs.nixlore.dev>
References: <352613@nixpkgs.nixlore.dev> <352613.rc1825051127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352613#discussion_r1825068091
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ax-platform/default.nix b/pkgs/development/python-modules/ax-platform/default.nix
> @@ -66,6 +68,10 @@ buildPythonPackage rec {
>      "--ignore=ax/service/tests/test_scheduler.py"
>      "--ignore=ax/service/tests/test_with_db_settings_base.py"
>      "--ignore=ax/storage"
> +    # E   sqlalchemy.exc.ArgumentError: Type annotation for "SQAMetric.scalarized_objective_children_metrics"
> +    # can't be correctly interpreted for Annotated Declarative Table form.
> +    # (Background on this error at: https://sqlalche.me/e/20/zlpr)
> +    "--ignore=ax/core/tests/test_experiment.py"

Thanks ! I wasn't sure.
I have removed the `sqlalchemy` dependency.
