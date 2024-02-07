From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules.doRename: Add doc comments
Date: Wed, 07 Feb 2024 01:19:24 +0000
Message-ID: <286544.rc1480768316@nixpkgs.nixlore.dev>
In-Reply-To: <286544.patch.fe36252019a7@nixpkgs.nixlore.dev>
References: <286544@nixpkgs.nixlore.dev> <286544.patch.fe36252019a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286544#discussion_r1480768316
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1256,7 +1256,68 @@ let
> [...]
> +    visible,
> +    # Whether to warn when a value is defined for the old option.
> +    # NOTE: This requires the NixOS assertions module to be imported, so
> +    #        - this generally does not work in submodules
> +    #        - this may or may not work outside NixOS
> +    warn,
> +    # A function that is applied to the merged option value, to form the value
> +    # of the old `from` option. Example: ``lib.warn "Obsolete option `${opt.old}' is used. Use `${opt.to}' instead."``

What does "merged" mean here? Reading only the docs for this function I couldn't quite understand this part or why it's needed. If in most cases people just want an identity function here (like in the example below), it might be useful to also mention that.
