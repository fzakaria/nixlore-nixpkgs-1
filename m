From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrangler: 3.80.1 -> 4.16.0
Date: Wed, 21 May 2025 19:05:19 +0000
Message-ID: <377334.rc2100977737@nixpkgs.nixlore.dev>
In-Reply-To: <377334.patch.2edbc076f072@nixpkgs.nixlore.dev>
References: <377334@nixpkgs.nixlore.dev> <377334.patch.2edbc076f072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377334#discussion_r2100977737
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
> @@ -87,6 +101,12 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgramArg = "-v";
> +  doInstallCheck = true;

> Yes, but this ensures that the version is checked. Even if it's set by default. 

That's already taken care of by

```suggestion
  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  doInstallCheck = true;
```

You only require `versionCheckProgramArg` if your program does not produce the version given one of the default arguments (`--help` or `--version`) and you therefore need to override those defaults.

> For me, this allows for better control;

However, you should just leave it as is now given your point that you like to be explicit.
Just wanted to make sure it was intentional. This comment and the previous one https://github.com/NixOS/nixpkgs/pull/377334#discussion_r2100724435 are resolved.
