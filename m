From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: make the derivation more composable
Date: Sun, 29 Sep 2024 21:46:30 +0000
Message-ID: <344541.rc1780186279@nixpkgs.nixlore.dev>
In-Reply-To: <344541.patch.2b42c16efb3f@nixpkgs.nixlore.dev>
References: <344541@nixpkgs.nixlore.dev> <344541.patch.2b42c16efb3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344541#discussion_r1780186279
X-GitHub-Login: MattSturgeon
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


```suggestion
  assert lib.assertMsg (attrs ? packpathDirs) "packpathDirs removed";
```

I believe best practice though would be to remove the `...` so that only supported args can be passed? Unless the args truly can be anything and will be passed on to another function.
