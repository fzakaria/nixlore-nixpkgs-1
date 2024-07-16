From: "junglerobba" <junglerobba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] @angular/cli: install shell completions
Date: Tue, 16 Jul 2024 16:46:23 +0000
Message-ID: <327583.rc1679745284@nixpkgs.nixlore.dev>
In-Reply-To: <327583.rc1679697445@nixpkgs.nixlore.dev>
References: <327583@nixpkgs.nixlore.dev> <327583.rc1679697445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327583#discussion_r1679745284
X-GitHub-Login: junglerobba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
> @@ -23,6 +23,13 @@ final: prev: {
>      prePatch = ''
>        export NG_CLI_ANALYTICS=false
>      '';
> +    nativeBuildInputs = [ pkgs.installShellFiles ];
> +    postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    for shell in bash zsh; do

https://angular.dev/cli/completion/script
According to the docs the script should be compatible with both
