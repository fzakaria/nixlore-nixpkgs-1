From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrangler: 3.80.1 -> 4.16.0
Date: Mon, 24 Feb 2025 07:25:42 +0000
Message-ID: <377334.rc1967133447@nixpkgs.nixlore.dev>
In-Reply-To: <377334.patch.2edbc076f072@nixpkgs.nixlore.dev>
References: <377334@nixpkgs.nixlore.dev> <377334.patch.2edbc076f072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377334#discussion_r1967133447
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
> @@ -87,6 +88,11 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgramArg = [ "--version" ];

```suggestion
  versionCheckProgramArg = [ "--version" ];
  doInstallCheck = true;
```
