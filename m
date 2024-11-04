From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `shell.nix`: Support `nix-shell -A`
Date: Mon, 04 Nov 2024 03:49:50 +0000
Message-ID: <353240.rc1827161091@nixpkgs.nixlore.dev>
In-Reply-To: <353240.rc1827037472@nixpkgs.nixlore.dev>
References: <353240@nixpkgs.nixlore.dev> <353240.rc1827037472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353240#discussion_r1827161091
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/shell.nix b/shell.nix
> @@ -17,8 +17,17 @@
> [...]
> +    # this file is intended to produce a shell in the first place,
> +    # and a `_type` tag could confuse some code.
> +    "_type"
> +  ];
>  in
> -pkgs.mkShellNoCC {
> +curPkgs
> +// pkgs.mkShellNoCC {

From my testing this seems to do the exact same thing. I feel like `passthru` is a slightly nicer alternative to avoid potentially attrset shadowing from `//`, not that `mkShellNoCC` and `pkgs` have anything in common now, but maybe in the future?
