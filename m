From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.plotly: cleanup, enable checks on darwin
Date: Thu, 10 Oct 2024 16:12:09 +0000
Message-ID: <347763.rc1795741499@nixpkgs.nixlore.dev>
In-Reply-To: <347763.rc1795735585@nixpkgs.nixlore.dev>
References: <347763@nixpkgs.nixlore.dev> <347763.rc1795735585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347763#discussion_r1795741499
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plotly/default.nix b/pkgs/development/python-modules/plotly/default.nix
> @@ -66,7 +65,7 @@ buildPythonPackage rec {
>      ipython
>      ipywidgets
>      which
> -    orca
> +    # orca # unable to locate binary, is this the right package?

FYI The reason orca isn't working as a check input here is one of its dependencies isn't building on Darwin (libaio, which is Linux-specific.)
