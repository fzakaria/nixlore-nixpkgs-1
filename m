From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add a checkPhase in the wrapper
Date: Tue, 05 Nov 2024 07:44:29 +0000
Message-ID: <352727.rc1828870793@nixpkgs.nixlore.dev>
In-Reply-To: <352727.patch.564a2846bbd0@nixpkgs.nixlore.dev>
References: <352727@nixpkgs.nixlore.dev> <352727.patch.564a2846bbd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352727#discussion_r1828870793
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -250,6 +250,13 @@ let
> [...]
>      vimPackage = myVimPackage;
>  
> +    checkPhase = ''
> +      runHook preCheck
> +
> +      $out/bin/nvim -i NONE -e +quitall!
> +      runHook postCheck
> +      '';

```suggestion
    '';
```
