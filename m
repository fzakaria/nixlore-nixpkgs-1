From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.modules: init `mkAliasDefinitionsWith`; simplify `doRename`; add `withLocation`
Date: Wed, 06 Aug 2025 15:12:24 +0000
Message-ID: <405317.rc2257521080@nixpkgs.nixlore.dev>
In-Reply-To: <405317.rc2247657229@nixpkgs.nixlore.dev>
References: <405317@nixpkgs.nixlore.dev> <405317.rc2247657229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405317#discussion_r2257521080
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1424,20 +1424,118 @@ let
> [...]
> +      # Set `withLocation = false` to preserve existing behaviour. TODO: Should it be true?
> +      withLocation = false;
> +    };
> +
> +  /**
> +    A function which transfers all definitions from one option to another.
> +    This is useful for renaming options, and also for including properties from
> +    another module system, including sub-modules.

I know we do this in markdown files. I didn't know we did it in nix comments too? I can't find many examples or nix comments that don't use either hard-wrapping or semantic-wrapping.

Happy to make the change though.
