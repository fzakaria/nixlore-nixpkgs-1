From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got: add withSsh flag and defaultEditor parameter
Date: Thu, 27 Jun 2024 11:37:46 +0000
Message-ID: <322600.rc1656977234@nixpkgs.nixlore.dev>
In-Reply-To: <322600.rc1654392303@nixpkgs.nixlore.dev>
References: <322600@nixpkgs.nixlore.dev> <322600.rc1654392303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322600#discussion_r1656977234
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/got/package.nix b/pkgs/by-name/go/got/package.nix
> @@ -13,8 +13,16 @@
> [...]
> +, withSsh ? false, openssh
> +# Default editor to use when neither VISUAL or EDITOR are defined
> +, withDefaultEditor ? false, nvi
> +, defaultEditor ? null
>  }:
>  
> +let
> +  defaultEditor' = if (defaultEditor != null) then defaultEditor else nvi;

There's a better way to handle this, see latest changes to this PR
