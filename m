From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312.python-on-whales: Fix Pydantic dependency check
Date: Thu, 06 Feb 2025 22:28:42 +0000
Message-ID: <379907.rc1945563953@nixpkgs.nixlore.dev>
In-Reply-To: <379907.patch.61a076dafcdc@nixpkgs.nixlore.dev>
References: <379907@nixpkgs.nixlore.dev> <379907.patch.61a076dafcdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379907#discussion_r1945563953
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-on-whales/default.nix b/pkgs/development/python-modules/python-on-whales/default.nix
> @@ -24,6 +24,12 @@ buildPythonPackage rec {
>      hash = "sha256-JjzBFVgPNnU0q5hL+RZJMs3WxbeZbBKyvsV6clUFjpE=";
>    };
> 
> +  # pythonRuntimeDepsCheck evaluates the more complex expression to 1.10.16 (!) and fails
> +  configurePhase = ''
> +    substituteInPlace requirements.txt \
> +      --replace "pydantic>=2,<3,!=2.0.*" "pydantic>=2.10.0,<3"

Note `--replace-fail` is preferred to `--replace`
