From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] substituteAll: disallow invalid arguments, fix plasma-workspace
Date: Sun, 20 Oct 2024 15:38:50 +0000
Message-ID: <350039.rc1807874606@nixpkgs.nixlore.dev>
In-Reply-To: <350039.patch.05624e48e28d@nixpkgs.nixlore.dev>
References: <350039@nixpkgs.nixlore.dev> <350039.patch.05624e48e28d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350039#discussion_r1807874606
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/substitute/substitute-all.nix b/pkgs/build-support/substitute/substitute-all.nix
> @@ -1,12 +1,20 @@
> [...]
> -  inherit (args) src;
> -  preferLocalBuild = true;
> -  allowSubstitutes = false;
> -} // args)
> +args:
> +let
> +  # keep this in sync with substituteAll
> +  isInvalidArgName = x: builtins.match "^[a-z][a-zA-Z0-9_]*$" x == null;

At least in bash variable names can also start with underscores and can be one character long.
