From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.modules: init `mkAliasDefinitionsWith`; simplify `doRename`; add `withLocation`
Date: Wed, 06 Aug 2025 15:02:40 +0000
Message-ID: <405317.rc2257492024@nixpkgs.nixlore.dev>
In-Reply-To: <405317.rc2247694843@nixpkgs.nixlore.dev>
References: <405317@nixpkgs.nixlore.dev> <405317.rc2247694843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405317#discussion_r2257492024
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1424,20 +1424,118 @@ let
> [...]
> +
> +      `withLocation` (Bool)
> +
> +      : Whether to preserve definitions original file location (`true` by default)
> +
> +    `option` (Option or Any)
> +
> +    : The option from which to transfer definitions, if defined.

I agree, stricter typing is usually better.

IIUC, this was done so that you can pass in `(options.foo.bar or {})` without errors. Would you propose that calling code checks `options ? foo.bar` before using the new function?

Or would an empty attrset qualify as a "attrset of option tree"?
