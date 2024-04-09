From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] lib: add option parameter for default value priority
Date: Tue, 09 Apr 2024 23:59:21 +0000
Message-ID: <296979.rc1558484184@nixpkgs.nixlore.dev>
In-Reply-To: <296979.rc1538261400@nixpkgs.nixlore.dev>
References: <296979@nixpkgs.nixlore.dev> <296979.rc1538261400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296979#discussion_r1558484184
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -780,9 +780,11 @@ let
> [...]
>      let
>        # Add in the default value for this option, if any.
> -      defs' =
> -          (optional (opt ? default)
> -            { file = head opt.declarations; value = mkOptionDefault opt.default; }) ++ defs;
> +      defs' = (optional (opt ? default) {
> +        file = head opt.declarations;
> +        value = (if opt.additive or false then id else mkOptionDefault) opt.default;

Edit: I was completely mistaken with the original comment, rewriting..
