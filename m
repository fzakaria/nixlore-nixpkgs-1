From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flet: fix flet by nix run complaining about missing flet
Date: Thu, 04 Jul 2024 11:55:41 +0000
Message-ID: <320913.rc1665601530@nixpkgs.nixlore.dev>
In-Reply-To: <320913.rc1657834314@nixpkgs.nixlore.dev>
References: <320913@nixpkgs.nixlore.dev> <320913.rc1657834314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320913#discussion_r1665601530
X-GitHub-Login: Artturin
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

Please try to find out why the additional wrapping is needed, ask in the nix python matrix channel if needed.
