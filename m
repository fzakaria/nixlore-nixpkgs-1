From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.awsiotsdk: patch in correct version string
Date: Sun, 30 Mar 2025 01:31:09 +0000
Message-ID: <394143.rc2020043405@nixpkgs.nixlore.dev>
In-Reply-To: <394143.rc2019699799@nixpkgs.nixlore.dev>
References: <394143@nixpkgs.nixlore.dev> <394143.rc2019699799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394143#discussion_r2020043405
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/awsiotsdk/default.nix b/pkgs/development/python-modules/awsiotsdk/default.nix
> @@ -23,6 +23,11 @@ buildPythonPackage rec {
>      hash = "sha256-vqx/OgQ/hgH6ULBI1I9+fD4CswQZDzfdNlhImbnQiKg=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace awsiot/__init__.py

I think this would be nicer because the line doesn't get super long
