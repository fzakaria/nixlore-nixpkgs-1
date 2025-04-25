From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.finetuning-scheduler: unbreak by removing setuptools bounds
Date: Fri, 25 Apr 2025 22:26:48 +0000
Message-ID: <400253.rc2060962247@nixpkgs.nixlore.dev>
In-Reply-To: <400253.patch.b4f359954b8f@nixpkgs.nixlore.dev>
References: <400253@nixpkgs.nixlore.dev> <400253.patch.b4f359954b8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400253#discussion_r2060962247
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/finetuning-scheduler/default.nix b/pkgs/development/python-modules/finetuning-scheduler/default.nix
> @@ -37,6 +37,10 @@ buildPythonPackage rec {
>      })
>    ];
> 
> +  postPatch = ''
> +    sed -e 's/"setuptools[<>].*"/"setuptools"/' -i pyproject.toml

I would prefer using `susbtituteInPlace` with `--replace-fail` as it would prevent the patch to fail silently.
