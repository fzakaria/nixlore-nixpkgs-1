From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets.matchAttrs: Avoid some list allocations when walking structure
Date: Sun, 26 Nov 2023 18:59:20 +0000
Message-ID: <269552.rc1405460343@nixpkgs.nixlore.dev>
In-Reply-To: <269552.patch.013a0a1357c4@nixpkgs.nixlore.dev>
References: <269552@nixpkgs.nixlore.dev> <269552.patch.013a0a1357c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269552#discussion_r1405460343
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -895,16 +898,24 @@ rec {
> [...]
> -      else if isAttrs pat then isAttrs val && matchAttrs pat val
> -      else pat == val
> -    ) [pattern attrs]));
> -
> +    all
> +    ( # Compare equality between `pattern` & `attrs`.
> +      attr:
> +      let

This `let` can be moved into the first `else` clause, saving an `Env` allocation when the first condition holds.
