From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qutebrowser: cleanup
Date: Mon, 06 Nov 2023 01:34:52 +0000
Message-ID: <265757.rc1382705982@nixpkgs.nixlore.dev>
In-Reply-To: <265757.rc1382699242@nixpkgs.nixlore.dev>
References: <265757@nixpkgs.nixlore.dev> <265757.rc1382699242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265757#discussion_r1382705982
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -86,7 +83,7 @@ python3.pkgs.buildPythonApplication {
>      runHook preInstall
>  
>      make -f misc/Makefile \
> -      PYTHON=${buildPackages.python3}/bin/python3 \
> +      PYTHON=${python3.pythonForBuild.interpreter} \

Yeah but there's a reason why people say our cross-compilation infrastructure is too confusing...  inconsistent naming is a big part of that.
