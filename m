From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qutebrowser: cleanup
Date: Mon, 06 Nov 2023 01:25:37 +0000
Message-ID: <265757.rc1382702785@nixpkgs.nixlore.dev>
In-Reply-To: <265757.rc1382699242@nixpkgs.nixlore.dev>
References: <265757@nixpkgs.nixlore.dev> <265757.rc1382699242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265757#discussion_r1382702785
X-GitHub-Login: Artturin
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

> ... there's a mistake in the opposite direction in pythons' passthrufuns.txt (with a TODO saying to correct it!) that undoes the error:

It's really just a naming issue, not a functional issue
