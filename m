From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: make the derivation more composable
Date: Thu, 03 Oct 2024 09:36:08 +0000
Message-ID: <344541.rc1785925481@nixpkgs.nixlore.dev>
In-Reply-To: <344541.rc1780186279@nixpkgs.nixlore.dev>
References: <344541@nixpkgs.nixlore.dev> <344541.rc1780186279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344541#discussion_r1785925481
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

> I believe best practice though would be to remove the ... so that only supported args can be passed?

I believe I was advised this when contributing to `/lib`. EDIT: https://github.com/NixOS/nixpkgs/pull/315411#discussion_r1692202381

IIRC the argument was something along the lines of: it's better for the function signature to _not_ be forward/backward compatible in ways that the function _itself_ is not.

e.g. if someone uses a feature of the function that is supported by a _newer_ nixpkgs than they have, they would not know that the feature has no effect.

Backwards compatibility can still be achieved by keeping stub `foo ? null,` parameters in the signature, but forward compatibility is more difficult because we don't know what will be added in the future.

Either way, the `...` isn't added by this PR, so this isn't feedback on the PR itself, just commenting on the existing code 🙃
