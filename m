From: "tsandrini" <tsandrini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.aw-watcher-vim: init at 2023-10-09
Date: Thu, 05 Dec 2024 19:38:05 +0000
Message-ID: <321472.rc1871976599@nixpkgs.nixlore.dev>
In-Reply-To: <321472.rc1871963833@nixpkgs.nixlore.dev>
References: <321472@nixpkgs.nixlore.dev> <321472.rc1871963833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321472#discussion_r1871976599
X-GitHub-Login: tsandrini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -258,6 +258,15 @@ in
>      }
>    );
>  
> +  aw-watcher-vim = super.aw-watcher-vim.overrideAttrs {
> +    patches = [
> +      (substituteAll {
> +        src = ./patches/aw-watcher-vim/program_paths.patch;
> +        curl = lib.getExe curl;

Just skimmed through https://github.com/NixOS/nixpkgs/blob/12f623110b58ef485ab4c8e140190586bd5e9229/pkgs/stdenv/generic/setup.sh#L1025 and it seems like its being appended if you don't specify it in the attribute name? Possibly? Perhaps? Mayhaps? :thinking:
