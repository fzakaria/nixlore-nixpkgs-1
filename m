From: "bakito" <bakito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubexporter: init at 0.6.3; maintainers: add bakito
Date: Sat, 22 Feb 2025 11:13:57 +0000
Message-ID: <384179.c2676151838@nixpkgs.nixlore.dev>
In-Reply-To: <384179@nixpkgs.nixlore.dev>
References: <384179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384179#issuecomment-2676151838
X-GitHub-Login: bakito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some suggestions:
> 
> ```diff
> diff --git a/pkgs/by-name/ku/kubexporter/package.nix b/pkgs/by-name/ku/kubexporter/package.nix
> index c41fd976847a..efd749a93b44 100644
> --- a/pkgs/by-name/ku/kubexporter/package.nix
> +++ b/pkgs/by-name/ku/kubexporter/package.nix
> @@ -2,6 +2,8 @@
>    lib,
>    buildGoModule,
>    fetchFromGitHub,
> +  versionCheckHook,
> +  nix-update-script,
>  }:
>  
>  buildGoModule rec {
> @@ -12,7 +14,7 @@ buildGoModule rec {
>    src = fetchFromGitHub {
>      owner = "bakito";
>      repo = "kubexporter";
> -    rev = "v${version}";
> +    tag = "v${version}";
>      hash = "sha256-u7IiDXr9tF4gTlKrKOY21Y4E2aVA0oC0XhZYKM8Z1QE=";
>    };
>  
> @@ -24,11 +26,18 @@ buildGoModule rec {
>      "-X github.com/bakito/kubexporter/version.Version=${version}"
>    ];
>  
> -  meta = with lib; {
> -    description = "KubExporter allows you to export resources from kubernetes as yaml/json files.";
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Tool for exporting Kubernetes resources as YAML or JSON files";
>      homepage = "https://github.com/bakito/kubexporter";
> -    license = licenses.asl20;
> -    maintainers = with maintainers; [ bakito ];
> +    changelog = "https://github.com/bakito/kubexporter/releases/tag/v${version}";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ bakito ];
>      mainProgram = "kubexporter";
>    };
>  }
> ```
> 
> Please also make a separate commit for adding yourself into the maintainers list.

@Tert0 changed applied, separate PR for maintainer is here:  #384177
Would a separate commit in this PR be enough?
