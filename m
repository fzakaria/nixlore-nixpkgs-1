From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xonsh: refactor
Date: Thu, 09 May 2024 08:13:03 +0000
Message-ID: <305316.rc1595122989@nixpkgs.nixlore.dev>
In-Reply-To: <305316.patch.970d7461074c@nixpkgs.nixlore.dev>
References: <305316@nixpkgs.nixlore.dev> <305316.patch.970d7461074c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305316#discussion_r1595122989
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xonsh/wrapper.nix b/pkgs/by-name/xo/xonsh/wrapper.nix
> @@ -0,0 +1,26 @@
> [...]
> +  # configurable options
> +  extraPackages ? (ps: [ ]),
> +}:
> +
> +let
> +  inherit (xonsh.passthru) python3;
> +
> +  pythonEnv = python3.withPackages

Does this approach allow overriding the python version (not the packages), i.e. using xonsh with e.g. python 3.12 despite python 3.11.9 being the current python3 version?
