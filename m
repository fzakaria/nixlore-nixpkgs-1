From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exe2hex: init at 1.5.2-unstable-2020-04-27
Date: Sat, 24 Feb 2024 11:59:56 +0000
Message-ID: <288126.rc1501419517@nixpkgs.nixlore.dev>
In-Reply-To: <288126.rc1501405819@nixpkgs.nixlore.dev>
References: <288126@nixpkgs.nixlore.dev> <288126.rc1501405819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288126#discussion_r1501419517
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exe2hex/package.nix b/pkgs/by-name/ex/exe2hex/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/{bin,share/exe2hex}
> +    cp exe2hex.py $out/share/exe2hex/
> +    makeWrapper ${python3}/bin/python $out/bin/exe2hex \
> +      --add-flags "$out/share/exe2hex/exe2hex.py" \
> +      --prefix PYTHONPATH : ${python3Packages.makePythonPath propagatedBuildInputs}

About `certutil`, should it provided by `nss` package I guess. `powershell` by `powershell` package even if the binary is `pwsh` instead of `powershell`. `winexe` comes from https://sourceforge.net/projects/winexe
