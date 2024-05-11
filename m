From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pykdtree: relax build-system numpy; unbreak
Date: Sat, 11 May 2024 07:58:09 +0000
Message-ID: <310753.rc1597392851@nixpkgs.nixlore.dev>
In-Reply-To: <310753.rc1597391404@nixpkgs.nixlore.dev>
References: <310753@nixpkgs.nixlore.dev> <310753.rc1597391404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310753#discussion_r1597392851
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pykdtree/default.nix b/pkgs/development/python-modules/pykdtree/default.nix
> @@ -24,6 +24,10 @@ buildPythonPackage rec {
>      hash = "sha256-zCCypnxkBWSFoxTSwrbbo1SvfuHI+42uG+byk2o3Q0E=";
>    };
> 
> +  postPatch = ''
> +    substituteInPlace pyproject.toml --replace "numpy>=2.0.0rc1,<3" "numpy"

if there is a mismatch the build will either succeed because system numpy matches criteria or the build will fail and log an error which will indicate the pattern needs to be updated. adding `--fail` will just cause unnecessary build failures, in my opinion.
