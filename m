From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: allow setting lsColorsFile to null
Date: Thu, 13 Mar 2025 16:53:55 +0000
Message-ID: <389549.rc1993949074@nixpkgs.nixlore.dev>
In-Reply-To: <389549.patch.379eddaed83d@nixpkgs.nixlore.dev>
References: <389549@nixpkgs.nixlore.dev> <389549.patch.379eddaed83d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389549#discussion_r1993949074
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/bash/ls-colors.nix b/nixos/modules/programs/bash/ls-colors.nix
> @@ -14,16 +14,20 @@ in
> [...]
>  
>    config = lib.mkIf enable {
>      programs.bash.promptPluginInit = ''
> -      eval "$(${pkgs.coreutils}/bin/dircolors -b ${config.programs.bash.lsColorsFile})"
> +      eval "$(${pkgs.coreutils}/bin/dircolors ${
> +        lib.optionalString (
> +          config.programs.bash.lsColorsFile != null
> +        ) ''-b ${config.programs.bash.lsColorsFile}''

The -b should always be present
