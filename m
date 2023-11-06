From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qutebrowser: cleanup
Date: Mon, 06 Nov 2023 02:28:59 +0000
Message-ID: <265757.rc1382727177@nixpkgs.nixlore.dev>
In-Reply-To: <265757.patch.2c6991d11948@nixpkgs.nixlore.dev>
References: <265757@nixpkgs.nixlore.dev> <265757.patch.2c6991d11948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265757#discussion_r1382727177
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -86,7 +83,7 @@ python3.pkgs.buildPythonApplication {
>      runHook preInstall
>  
>      make -f misc/Makefile \
> -      PYTHON=${buildPackages.python3}/bin/python3 \
> +      PYTHON=${python3.pythonOnBuildForHost.interpreter} \

You can also remove the `buildPackages` argument from the top of the file now as well
