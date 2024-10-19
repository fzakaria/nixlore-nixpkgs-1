From: "jukremer" <jukremer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prettier-plugin-go-template: fix install script
Date: Sat, 19 Oct 2024 05:57:17 +0000
Message-ID: <349332.rc1807196163@nixpkgs.nixlore.dev>
In-Reply-To: <349332.rc1807184069@nixpkgs.nixlore.dev>
References: <349332@nixpkgs.nixlore.dev> <349332.rc1807184069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349332#discussion_r1807196163
X-GitHub-Login: jukremer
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

I'm not really sure, I searched on GitHub how others got it working and found [this](https://github.com/42LoCo42/obscura/blob/28a5f8377bab82895c9bc4f20ac8738cbb17caa1/packages/prettier-plugin-go-template.nix#L12). 

Apart from ulid and prettier those are just dev dependencies.
