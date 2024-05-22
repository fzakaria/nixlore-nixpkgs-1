From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvimpager: 0.12.0 -> 0.13.0
Date: Wed, 22 May 2024 16:37:26 +0000
Message-ID: <313251.rc1610311493@nixpkgs.nixlore.dev>
In-Reply-To: <313251.patch.eff2e77eee92@nixpkgs.nixlore.dev>
References: <313251@nixpkgs.nixlore.dev> <313251.patch.eff2e77eee92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313251#discussion_r1610311493
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nvimpager/default.nix b/pkgs/tools/misc/nvimpager/default.nix
> @@ -25,18 +25,17 @@ stdenv.mkDerivation rec {
>    buildFlags = [ "nvimpager.configured" "nvimpager.1" ];
>    preBuild = ''
>      patchShebangs nvimpager
> -    substituteInPlace nvimpager --replace ':-nvim' ':-${neovim}/bin/nvim'
> +    substituteInPlace nvimpager --replace-fail ':-nvim' ':-${neovim}/bin/nvim'

```suggestion
    substituteInPlace nvimpager --replace-fail ':-nvim' ':-${lib.getExe neovim}'
```
