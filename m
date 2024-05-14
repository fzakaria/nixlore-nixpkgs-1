From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-kernel: fix and add smoke test
Date: Tue, 14 May 2024 13:40:10 +0000
Message-ID: <311507.rc1600064812@nixpkgs.nixlore.dev>
In-Reply-To: <311507.patch.0427fa64c847@nixpkgs.nixlore.dev>
References: <311507@nixpkgs.nixlore.dev> <311507.patch.0427fa64c847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311507#discussion_r1600064812
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bash-kernel/default.nix b/pkgs/development/python-modules/bash-kernel/default.nix
> @@ -45,8 +45,16 @@ buildPythonPackage rec {
>      ${python.pythonOnBuildForHost.interpreter} -m bash_kernel.install --prefix $out
>    '';
>  
> -  # no tests
> -  doCheck = false;
> +  checkPhase = ''
> +    # Create a JUPYTER_PATH with the kernelspec

maybe add the `runHook preCheck` / `runHook postCheck`. Dunno how it could matter but it helps keep some consistency.
