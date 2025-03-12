From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.findpython: add nixpkgs python to list of python_cmds
Date: Wed, 12 Mar 2025 06:57:56 +0000
Message-ID: <387365.rc1990727451@nixpkgs.nixlore.dev>
In-Reply-To: <387365.rc1990066830@nixpkgs.nixlore.dev>
References: <387365@nixpkgs.nixlore.dev> <387365.rc1990066830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387365#discussion_r1990727451
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1123,6 +1123,15 @@ let
>          '';
>      });
> 
> +    findpython = old.findpython.overrideAttrs (attrs: {
> +      postPatch = ''
> +        substituteInPlace "R/find_python_cmd.r" \
> +          --replace-fail "python_cmds[which(python_cmds != \"\")]" \
> +          "python_cmds <- c(python_cmds, \"${lib.getBin pkgs.python3}/bin/python3\")

done
