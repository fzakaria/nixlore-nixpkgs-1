From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basedpyright: 1.19.0 -> 1.21.0
Date: Thu, 07 Nov 2024 19:57:02 +0000
Message-ID: <354204.c2463096251@nixpkgs.nixlore.dev>
In-Reply-To: <354204@nixpkgs.nixlore.dev>
References: <354204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354204#issuecomment-2463096251
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for this detailed report and the PR too. This is much simpler indeed !
> 
> A few things:
> 
>     * Do `version` and `src` still need to be in a `let` `in` block ? Couldn't we go back to a more standard `finalAttrs` implem ?

I think they still need to be there, yes. `docstubs` needs to be in the `let [...] in` block, and that needs access to `src`, which needs access to `version`.
 
>     * Could you add `versionCheckHook` (and then maybe remove `passthru.tests.version`). See [here](https://github.com/NixOS/nixpkgs/blob/10ff7c5e10cbef2c21433c560abcea04e805c1fe/pkgs/by-name/ty/typst/package.nix#L69-L73) for an example.

Done!
 
>     * You commented `sourceRoot` but didn't remove it completely.

Good catch! A couple more comments needed updating too. Thanks for the tip!
