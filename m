From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] substituteAll: disallow invalid arguments, fix plasma-workspace
Date: Sun, 20 Oct 2024 15:55:35 +0000
Message-ID: <350039.rc1807877649@nixpkgs.nixlore.dev>
In-Reply-To: <350039.rc1807874606@nixpkgs.nixlore.dev>
References: <350039@nixpkgs.nixlore.dev> <350039.rc1807874606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350039#discussion_r1807877649
X-GitHub-Login: K900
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

Yeah, reworded the message to actually describe the requirements.
