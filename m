From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prettier-plugin-go-template: fix install script
Date: Sat, 19 Oct 2024 20:35:24 +0000
Message-ID: <349332.rc1807473826@nixpkgs.nixlore.dev>
In-Reply-To: <349332.rc1807184069@nixpkgs.nixlore.dev>
References: <349332@nixpkgs.nixlore.dev> <349332.rc1807184069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349332#discussion_r1807473826
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier-plugin-go-template/package.nix b/pkgs/by-name/pr/prettier-plugin-go-template/package.nix
> @@ -17,6 +17,13 @@ buildNpmPackage rec {
> [...]
>    npmDepsHash = "sha256-PpJnVZFRxpUHux2jIBDtyBS4qNo6IJY4kwTAq6stEVQ=";
>  
> +  dontNpmPrune = true;
> +
> +  postInstall = ''
> +    cd "$nodeModulesPath"
> +    find -mindepth 1 -maxdepth 1 -type d | grep -Exv "\./(ulid|prettier)" | xargs rm -rf
> +  '';

My proposed change only deals with proper escaping of files with spaces in them. For the comment you can describe the error you'd see without the fix
