From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] netbox: 3.7.8 -> 4.1.3
Date: Fri, 02 Aug 2024 12:20:40 +0000
Message-ID: <331750.rc1701773262@nixpkgs.nixlore.dev>
In-Reply-To: <331750.patch.bfcf52beea44@nixpkgs.nixlore.dev>
References: <331750@nixpkgs.nixlore.dev> <331750.patch.bfcf52beea44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331750#discussion_r1701773262
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-mptt/default.nix b/pkgs/development/python-modules/django-mptt/default.nix
> @@ -2,35 +2,33 @@
> [...]
>    pythonImportsCheck = [ "mptt" ];
>  
> -  checkPhase = ''
> -    runHook preCheck
> -    ${python.interpreter} tests/manage.py test
> -    runHook postCheck
> -  '';
> +  # No pytest checks, since they depend on model_mommy, which is deprecated

Set `doCheck = false` in this case.
