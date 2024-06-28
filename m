From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flet: fix flet by nix run complaining about missing flet
Date: Fri, 28 Jun 2024 12:23:44 +0000
Message-ID: <320913.rc1658664333@nixpkgs.nixlore.dev>
In-Reply-To: <320913.rc1657834314@nixpkgs.nixlore.dev>
References: <320913@nixpkgs.nixlore.dev> <320913.rc1657834314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320913#discussion_r1658664333
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flet/default.nix b/pkgs/development/python-modules/flet/default.nix
> @@ -62,6 +63,11 @@ buildPythonPackage rec {
>  
>    doCheck = false;
>  
> +  fixupPhase = ''
> +    wrapProgram $out/bin/flet \
> +      --prefix PYTHONPATH : $PYTHONPATH
> +  '';

Try with any example from https://github.com/flet-dev/examples
