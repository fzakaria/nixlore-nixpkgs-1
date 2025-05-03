From: "eihqnh" <eihqnh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-seek: init at 0.1.0
Date: Sat, 03 May 2025 01:58:09 +0000
Message-ID: <403577.c2848360687@nixpkgs.nixlore.dev>
In-Reply-To: <403577@nixpkgs.nixlore.dev>
References: <403577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403577#issuecomment-2848360687
X-GitHub-Login: eihqnh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you don't have a Darwin machine you can start a GitHub Actions runner and connect to it via ssh to debug the problem. nixpkgs-review-gha provides a "build" workflow for that, you can just omit the packages input, disable all the systems you don't need and enable the upterm option, then you get a hostname in the build logs to which you can connect. For the system I would recommend using the aarch64-darwin runner as x86_64-darwin is kinda slow usually



> @qwqawawow you could try using the following patch, this should build at least on aarch64-darwin:
> 
> ```diff
> diff --git a/pkgs/by-name/ca/cargo-seek/package.nix b/pkgs/by-name/ca/cargo-seek/package.nix
> index 0486daaed..7e026f49e 100644
> --- a/pkgs/by-name/ca/cargo-seek/package.nix
> +++ b/pkgs/by-name/ca/cargo-seek/package.nix
> @@ -6,6 +6,7 @@
>    pkg-config,
>    rustPlatform,
>    versionCheckHook,
> +  writableTmpDirAsHomeHook,
>  }:
> 
>  rustPlatform.buildRustPackage (finalAttrs: {
> @@ -29,9 +30,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      openssl
>    ];
> 
> -  nativeInstallCheckInputs = [ versionCheckHook ];
> -  versionCheckProgramArg = "--version";
>    doInstallCheck = true;
> +  nativeInstallCheckInputs = [ writableTmpDirAsHomeHook ];
> +  # We cannot use `versionCheckHook` here since access to the $HOME directory is required.
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +    $out/bin/cargo-seek --version | grep "${finalAttrs.version}"
> +    runHook postInstallCheck
> +  '';
> 
>    passthru.updateScript = nix-update-script { };
> ```

Done.Thanks you very much. I learnd a lot :D
