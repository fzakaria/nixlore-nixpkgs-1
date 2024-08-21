From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pyfwup: 0.5.0 -> 0.5.2
Date: Wed, 21 Aug 2024 21:09:52 +0000
Message-ID: <332596.rc1725758154@nixpkgs.nixlore.dev>
In-Reply-To: <332596.patch.1de931f2335c@nixpkgs.nixlore.dev>
References: <332596@nixpkgs.nixlore.dev> <332596.patch.1de931f2335c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332596#discussion_r1725758154
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyfwup/default.nix b/pkgs/development/python-modules/pyfwup/default.nix
> @@ -25,16 +24,18 @@ buildPythonPackage rec {
>      hash = "sha256-Kyc3f8beTg0W1+U7SvZuNPN1pdsco9rBUfoEtR7AI44=";
>    };
> 
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail '"setuptools-git-versioning<2"' ""

I think you'll also need to replace `dynamic = ["version"]`
