From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.chart-studio: Remove nose dependency
Date: Fri, 26 Jul 2024 22:13:56 +0000
Message-ID: <330248.rc1693646209@nixpkgs.nixlore.dev>
In-Reply-To: <330248.rc1693574307@nixpkgs.nixlore.dev>
References: <330248@nixpkgs.nixlore.dev> <330248.rc1693574307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330248#discussion_r1693646209
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chart-studio/default.nix b/pkgs/development/python-modules/chart-studio/default.nix
> @@ -38,18 +38,23 @@ buildPythonPackage rec {
> [...]
> -    nose
> +    pytestCheckHook
>      pytest
>    ];
> -  # most tests talk to a service
> -  checkPhase = ''
> -    HOME=$TMPDIR pytest chart_studio/tests/test_core chart_studio/tests/test_plot_ly/test_api
> +  preCheck = ''

Added one
