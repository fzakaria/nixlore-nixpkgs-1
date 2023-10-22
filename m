From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild: Locally own the nixos-rebuild (bash) completions
Date: Sun, 22 Oct 2023 07:01:42 +0000
Message-ID: <262684.rc1367849890@nixpkgs.nixlore.dev>
In-Reply-To: <262684.patch.5e7607353937@nixpkgs.nixlore.dev>
References: <262684@nixpkgs.nixlore.dev> <262684.patch.5e7607353937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262684#discussion_r1367849890
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/nix-bash-completions/default.nix b/pkgs/shells/bash/nix-bash-completions/default.nix
> @@ -13,7 +13,10 @@ stdenv.mkDerivation rec {
>  
>    postPatch = ''
>      # Nix 2.4+ provides its own completion for the nix command, see https://github.com/hedning/nix-bash-completions/issues/20
> -    substituteInPlace _nix --replace 'nix nixos-option' 'nixos-option'
> +    # NixOS provides its own completions for nixos-rebuild now.
> +    substituteInPlace _nix \
> +      --replace 'nix nixos-option' 'nixos-option' \
> +      --replace 'nixos-rebuild nixos-install' 'nixos-install'

Here I've re-used the pattern used to drop `nix` from the commands.

Note that the generated files (for auto-loading) use this list in the completion generation file to produce files, so it's the only place `nixos-rebuild` needs to be removed to prevent the completion for `nixos-rebuild` to be used.
