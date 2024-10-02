From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: make the derivation more composable
Date: Wed, 02 Oct 2024 22:22:20 +0000
Message-ID: <344541.rc1785307807@nixpkgs.nixlore.dev>
In-Reply-To: <344541.rc1780186279@nixpkgs.nixlore.dev>
References: <344541@nixpkgs.nixlore.dev> <344541.rc1780186279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344541#discussion_r1785307807
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -40,22 +47,59 @@ let
> [...]
> +    , packpathDirs ? null # not used anymore
> +    , plugins ? []
>      , ...
> -  }:
> +  }@attrs:
>    assert withPython2 -> throw "Python2 support has been removed from the neovim wrapper, please remove withPython2 and python2Env.";
>  
> +  # assert packpathDirs -> throw "Packpathdirs removed";

funny I am of the opposite opinion ^^' it lets the package be forward and backward compatible (you can mix different versions of nixpkgs) and add warnings such as this one.
