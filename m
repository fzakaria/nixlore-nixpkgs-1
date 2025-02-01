From: "kpbaks" <kpbaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simple-completion-language-server: init at 0-unstable-2025-01-31
Date: Sat, 01 Feb 2025 19:23:46 +0000
Message-ID: <378338.c2629079536@nixpkgs.nixlore.dev>
In-Reply-To: <378338@nixpkgs.nixlore.dev>
References: <378338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378338#issuecomment-2629079536
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Optional Suggestion:
> 
> ```diff
> diff --git a/pkgs/by-name/si/simple-completion-language-server/package.nix b/pkgs/by-name/si/simple-completion-language-server/package.nix
> index 4fb4688226b6..e5f5ac898009 100644
> --- a/pkgs/by-name/si/simple-completion-language-server/package.nix
> +++ b/pkgs/by-name/si/simple-completion-language-server/package.nix
> @@ -2,6 +2,7 @@
>    lib,
>    fetchFromGitHub,
>    rustPlatform,
> +  nix-update-script,
>    withCitation ? true,
>  }:
>  
> @@ -21,6 +22,10 @@ rustPlatform.buildRustPackage {
>  
>    buildFeatures = lib.optional withCitation [ "citation" ];
>  
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [ "--version=branch=main" ];
> +  };
> +
>    meta = {
>      description = "Language server to enable word completion and snippets for Helix editor";
>      license = [ lib.licenses.mit ];
> ```
> 
> When applied, `nix-shell maintainers/scripts/update.nix --argstr path simple-completion-language-server` can be used to update the package semi-automatically, and @r-ryantm uses this for automatic Update-PR creation. This will update the package to the newest commit in the `main` branch. Therefore, I am not sure if you want this.

Interesting. What is you experience with using this feature for other packages? As far as I can tell from this [comment](https://github.com/estin/simple-completion-language-server/issues/124#issuecomment-2603794515) the project author intends to use tags and semver for releases in the future, so it is probably best not to include.
