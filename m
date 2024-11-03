From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scmutils: init at 20230902
Date: Sun, 03 Nov 2024 10:16:47 +0000
Message-ID: <340184.rc1826947618@nixpkgs.nixlore.dev>
In-Reply-To: <340184.patch.f257eded3e1c@nixpkgs.nixlore.dev>
References: <340184@nixpkgs.nixlore.dev> <340184.patch.f257eded3e1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340184#discussion_r1826947618
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scmutils/package.nix b/pkgs/by-name/sc/scmutils/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  buildInputs = [ mitschemeX11 ];
> +
> +  configurePhase = ''
> +    ln -r -s kernel/ghelper-pro.scm kernel/ghelper.scm
> +    ln -r -s solve/nnsolve.scm solve/solve.scm
> +    substituteInPlace load.scm \
> +      --replace-fail '/usr/local/scmutils/' "$out/lib/mit-scheme/"

```suggestion
    runHook preConfigure
    ln -r -s kernel/ghelper-pro.scm kernel/ghelper.scm
    ln -r -s solve/nnsolve.scm solve/solve.scm
    substituteInPlace load.scm \
      --replace-fail '/usr/local/scmutils/' "$out/lib/mit-scheme/"
    runHook postConfigure
```
