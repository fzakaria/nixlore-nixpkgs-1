From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qutebrowser: don't use distutils
Date: Fri, 12 Jul 2024 21:23:01 +0000
Message-ID: <326607.rc1676473094@nixpkgs.nixlore.dev>
In-Reply-To: <326607.patch.da062e0e15d2@nixpkgs.nixlore.dev>
References: <326607@nixpkgs.nixlore.dev> <326607.patch.da062e0e15d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326607#discussion_r1676473094
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -83,7 +83,7 @@ python3.pkgs.buildPythonApplication {
>      runHook preInstall
>  
>      make -f misc/Makefile \
> -      PYTHON=${python3.pythonOnBuildForHost.interpreter} \
> +      PYTHON=${(python3.pythonOnBuildForHost.withPackages (ps: with ps; [ setuptools ])).interpreter} \

damn I tried that, but at the wrong layer I guess :sweat_smile: :facepalm: 

Good catch
